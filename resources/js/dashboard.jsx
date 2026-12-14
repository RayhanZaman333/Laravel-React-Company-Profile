
import React, { useEffect, useRef, useState } from 'react';

const pretty = s =>
    s.replaceAll('_', ' ').replace(/\b\w/g, c => c.toUpperCase());

const palette = [
    '#3764df',
    '#12a89d',
    '#8b5cdb',
    '#f2a13c',
    '#5198dd',
    '#df7187',
    '#386f86',
    '#7e91ad'
];

const icons = {
    pages: 'file-earmark-text',
    services: 'layers',
    projects: 'grid-1x2',
    news: 'newspaper',
    clients: 'buildings',
    team_members: 'people',
    documents: 'folder2-open',
    certificates: 'award',
    page_sections: 'layout-text-window',
    project_capabilities: 'stars',
    project_insights: 'graph-up-arrow',
    project_resources: 'file-earmark-arrow-down',
    enquiries: 'envelope',
    chat_conversations: 'chat-dots',
    users: 'person-circle',
    page_views: 'eye',
    login_logs: 'shield-check'
};

let chartsPromise;

function loadCharts() {
    if (!chartsPromise) {
        chartsPromise = new Promise((resolve, reject) => {
            const start = Date.now();

            function wait() {
                if (window.google?.charts) {
                    try {
                        google.charts.load('current', {
                            packages: ['corechart']
                        });

                        google.charts.setOnLoadCallback(() => {
                            resolve(google.visualization);
                        });
                    } catch (e) {
                        reject(e);
                    }
                } else if (Date.now() - start < 8000) {
                    setTimeout(wait, 150);
                } else {
                    reject(new Error('Charts unavailable'));
                }
            }

            wait();

            setTimeout(() => {
                reject(new Error('Charts unavailable'));
            }, 12000);
        });
    }

    return chartsPromise;
}

function Chart({
    title,
    subtitle,
    type,
    headers,
    rows,
    link,
    onNavigate
}) {
    const ref = useRef(null);

    const [ready, R] = useState(false);

    const signature = JSON.stringify([
        headers,
        rows,
        type
    ]);

    const numeric = rows.some(r =>
        r.slice(1).some(n => Number(n) > 0)
    );

    useEffect(() => {
        let live = true;
        let observer;
        let chart;

        R(false);

        if (!numeric) {
            return;
        }

        loadCharts()
            .then(v => {
                if (!live || !ref.current) {
                    return;
                }

                const data = v.arrayToDataTable([
                    headers,
                    ...rows
                ]);

                const draw = () => {
                    if (
                        !live ||
                        !ref.current ||
                        ref.current.clientWidth < 5
                    ) {
                        return;
                    }

                    const opts = {
                        height: 274,
                        backgroundColor: 'transparent',
                        colors: palette,
                        fontName: 'Arial',
                        fontSize: 11,

                        legend: {
                            position: 'bottom',
                            textStyle: {
                                color: '#53657c',
                                fontSize: 11
                            }
                        },

                        chartArea: {
                            left: type === 'BarChart' ? 120 : 44,
                            right: 18,
                            top: 14,
                            bottom: 60,
                            width: '82%',
                            height: '70%'
                        },

                        hAxis: {
                            textStyle: {
                                color: '#60748c',
                                fontSize: 10
                            },
                            gridlines: {
                                color: '#edf1f6'
                            },
                            minValue: 0
                        },

                        vAxis: {
                            textStyle: {
                                color: '#60748c',
                                fontSize: 10
                            },
                            gridlines: {
                                color: '#edf1f6'
                            },
                            minValue: 0
                        },

                        tooltip: {
                            textStyle: {
                                fontSize: 12
                            }
                        },

                        animation: {
                            duration: 300,
                            easing: 'out',
                            startup: true
                        },

                        bar: {
                            groupWidth: '58%'
                        }
                    };

                    if (type === 'PieChart') {
                        Object.assign(opts, {
                            pieHole: 0.58,
                            pieSliceText: 'none',

                            chartArea: {
                                width: '95%',
                                height: '76%'
                            },

                            legend: {
                                position: 'bottom',
                                textStyle: {
                                    fontSize: 10
                                }
                            }
                        });
                    }

                    if (type === 'AreaChart') {
                        Object.assign(opts, {
                            legend: 'none',
                            areaOpacity: 0.17,
                            lineWidth: 3,
                            pointSize: 2,

                            hAxis: {
                                showTextEvery: 7,

                                textStyle: {
                                    fontSize: 10,
                                    color: '#60748c'
                                }
                            }
                        });
                    }

                    if (type === 'BarChart') {
                        opts.legend =
                            headers.length > 2
                                ? opts.legend
                                : 'none';
                    }

                    if (type === 'ColumnChart') {
                        opts.legend =
                            headers.length > 2
                                ? opts.legend
                                : 'none';
                    }

                    if (
                        headers.length > 2 &&
                        type === 'BarChart'
                    ) {
                        opts.isStacked = true;
                    }

                    chart ??= new v[type](ref.current);

                    chart.draw(data, opts);

                    R(true);
                };

                draw();

                if (window.ResizeObserver) {
                    observer = new ResizeObserver(draw);

                    observer.observe(ref.current);
                } else {
                    window.addEventListener('resize', draw);
                }

                if (!window.ResizeObserver) {
                    observer = {
                        disconnect: () => {
                            window.removeEventListener(
                                'resize',
                                draw
                            );
                        }
                    };
                }
            })
            .catch(() => {});

        return () => {
            live = false;

            observer?.disconnect();

            chart?.clearChart();
        };
    }, [signature, numeric]);

    return (
        <section className="panel dash-chart">
            <div className="dash-chart-head">
                <div>
                    <h3>{title}</h3>

                    <p>{subtitle}</p>
                </div>

                {link && (
                    <button
                        className="dash-link"
                        onClick={() => onNavigate(link)}
                        aria-label={'Manage ' + title}
                    >
                        <i className="bi bi-arrow-up-right" />
                    </button>
                )}
            </div>

            {numeric ? (
                <>
                    <div
                        className="dash-chart-canvas"
                        ref={ref}
                        aria-label={title}
                    />

                    {!ready && (
                        <div className="dash-chart-fallback">
                            {rows.map((r, i) => (
                                <div key={i}>
                                    <span>{r[0]}</span>

                                    <strong>
                                        {r
                                            .slice(1)
                                            .map(n =>
                                                Number(n).toLocaleString()
                                            )
                                            .join(' / ')}
                                    </strong>
                                </div>
                            ))}
                        </div>
                    )}

                    <details className="dash-data">
                        <summary>
                            View chart data
                        </summary>

                        <div className="table-responsive">
                            <table className="table table-sm">
                                <thead>
                                    <tr>
                                        {headers.map(h => (
                                            <th key={h}>
                                                {h}
                                            </th>
                                        ))}
                                    </tr>
                                </thead>

                                <tbody>
                                    {rows.map((r, i) => (
                                        <tr key={i}>
                                            {r.map((x, j) => (
                                                <td key={j}>
                                                    {x}
                                                </td>
                                            ))}
                                        </tr>
                                    ))}
                                </tbody>
                            </table>
                        </div>
                    </details>
                </>
            ) : (
                <div className="dash-empty">
                    <i className="bi bi-bar-chart" />

                    <strong>
                        No activity recorded yet
                    </strong>

                    <span>
                        Data will appear here as records become
                        available.
                    </span>
                </div>
            )}
        </section>
    );
}

export function Dashboard({
    data,
    meta,
    onNavigate
}) {
    if (!data) {
        return (
            <div
                className="panel"
                role="status"
            >
                Loading dashboard…
            </div>
        );
    }

    const counts = Object.entries(
        data.counts || {}
    ).filter(([k]) => meta.modules[k]);

    const go = k =>
        meta.modules[k] && onNavigate(k);

    const labels = k =>
        meta.modules[k]?.label || pretty(k);

    const has = k =>
        !!meta.modules[k];

    const published = (
        data.visibility || []
    ).reduce(
        (n, r) => n + r.active,
        0
    );

    const total = (
        data.visibility || []
    ).reduce(
        (n, r) => n + r.active + r.inactive,
        0
    );

    const visits = (
        data.views || []
    ).reduce(
        (n, r) => n + Number(r.total),
        0
    );

    const content = counts.filter(([k]) =>
        [
            'pages',
            'services',
            'projects',
            'news',
            'clients',
            'team_members',
            'documents',
            'certificates'
        ].includes(k)
    );

    const chart = (
        key,
        title,
        subtitle,
        type,
        headers,
        rows,
        link,
        wide = false
    ) => (
        <div
            key={key}
            className={
                wide
                    ? 'col-12 col-xl-7'
                    : 'col-12 col-lg-6 col-xl-5'
            }
        >
            <Chart
                {...{
                    title,
                    subtitle,
                    type,
                    headers,
                    rows,
                    link,
                    onNavigate: go
                }}
            />
        </div>
    );

    return (
        <div className="dash-v3">

            {/* Dashboard Welcome Section */}
            <div className="dash-welcome">
                <div>
                    <span className="eyebrow-admin">
                        TSE · WEBSITE INTELLIGENCE
                    </span>

                    <h1>
                        Content. Performance. Clarity.
                    </h1>

                    {/* <p>
                        Monitor your digital presence and manage
                        content in one workspace.
                    </p> */}

                    {/* <div className="dash-welcome-meta">
                        <span>
                            <i className="bi bi-circle-fill" />
                            {' '}
                            Live database overview
                        </span>

                        {total > 0 && (
                            <span>
                                {Math.round(
                                    published / total * 100
                                )}
                                % content active
                            </span>
                        )}
                    </div> */}
                </div>

                <div
                    className="dash-orbit"
                    aria-hidden="true"
                >
                    <i className="bi bi-activity" />
                </div>
            </div>

            {/* Module Overview Heading */}
            <div className="dash-heading">
                <div>
                    <h2>
                        Module overview
                    </h2>

                    {/* <p>
                        Open any card to manage its records.
                    </p> */}
                </div>

                <span className="dash-label">
                    {counts.length} available modules
                </span>
            </div>

            {/* Dynamic Module Summary Cards */}
            <div className="row g-3 mb-4">
                {counts.map(([k, n], i) => (
                    <div
                        className="col-6 col-md-4 col-xl-3"
                        key={k}
                    >
                        <button
                            className="dash-metric"
                            type="button"
                            style={{
                                '--metric-color':
                                    palette[i % palette.length]
                            }}
                            onClick={() => go(k)}
                        >
                            <span className="dash-metric-top">
                                <span className="dash-metric-icon">
                                    <i
                                        className={
                                            'bi bi-' +
                                            (icons[k] || 'grid')
                                        }
                                    />
                                </span>

                                <i className="bi bi-arrow-up-right dash-arrow" />
                            </span>

                            <span className="dash-metric-name">
                                {k === 'page_views'
                                    ? 'Total page views'
                                    : labels(k)}
                            </span>

                            <strong>
                                {Number(n).toLocaleString()}
                            </strong>

                            <span className="dash-metric-foot">
                                {k === 'page_views'
                                    ? 'All recorded visits'
                                    : 'Manage records'}

                                <i className="bi bi-chevron-right" />
                            </span>
                        </button>
                    </div>
                ))}
            </div>

            {/* Performance and Analytics Heading */}
            <div className="dash-heading">
                <div>
                    <h2>
                        Performance & analytics
                    </h2>

                    <p>
                        Actual website and module activity,
                        not sample statistics.
                    </p>
                </div>
            </div>

            {/* Dashboard Charts */}
            <div className="row g-3 dash-chart-grid">

                {/* Website Traffic Area Chart */}
                {has('page_views') &&
                    chart(
                        'traffic',
                        'Website traffic',
                        `${visits.toLocaleString()} views in the last 30 days`,
                        'AreaChart',
                        [
                            'Day',
                            'Views'
                        ],
                        (data.views || []).map(r => [
                            r.day.slice(5),
                            Number(r.total)
                        ]),
                        'page_views',
                        true
                    )
                }

                {/* Content Composition Donut Chart */}
                {content.length > 0 &&
                    chart(
                        'content',
                        'Content composition',
                        'Records by content module',
                        'PieChart',
                        [
                            'Module',
                            'Records'
                        ],
                        content.map(([k, v]) => [
                            labels(k),
                            Number(v)
                        ]),
                        null
                    )
                }

                {/* Publication Status Stacked Bar Chart */}
                {(data.visibility || []).length > 0 &&
                    chart(
                        'visibility',
                        'Publication status',
                        'Active and inactive content records',
                        'BarChart',
                        [
                            'Module',
                            'Active',
                            'Inactive'
                        ],
                        data.visibility.map(r => [
                            labels(r.module),
                            Number(r.active),
                            Number(r.inactive)
                        ]),
                        null,
                        true
                    )
                }

                {/* News Category Column Chart */}
                {has('news') &&
                    chart(
                        'news',
                        'News by category',
                        'Published and active articles',
                        'ColumnChart',
                        [
                            'Category',
                            'Articles'
                        ],
                        (data.news_categories || []).map(r => [
                            r.category,
                            Number(r.total)
                        ]),
                        'news'
                    )
                }

                {/* Projects by Service Bar Chart */}
                {has('services') &&
                    has('projects') &&
                    chart(
                        'services',
                        'Projects by service',
                        'Active projects; a project may belong to multiple services',
                        'BarChart',
                        [
                            'Service',
                            'Projects'
                        ],
                        (data.service_projects || []).map(r => [
                            r.label,
                            Number(r.total)
                        ]),
                        'projects',
                        true
                    )
                }

                {/* Most Visited Pages Bar Chart */}
                {has('page_views') &&
                    chart(
                        'popular',
                        'Most visited pages',
                        'Top eight URLs · all time',
                        'BarChart',
                        [
                            'Path',
                            'Views'
                        ],
                        (data.popular || []).map(r => [
                            r.path,
                            Number(r.total)
                        ]),
                        'page_views'
                    )
                }

                {/* Customer Engagement Column Chart */}
                {Object.keys(data.engagement || {}).length > 0 &&
                    chart(
                        'engagement',
                        'Customer engagement',
                        'New enquiries and conversations · 30 days',
                        'ColumnChart',
                        [
                            'Channel',
                            'Records'
                        ],
                        Object.entries(data.engagement).map(
                            ([k, v]) => [
                                labels(k),
                                Number(v)
                            ]
                        ),
                        has('enquiries')
                            ? 'enquiries'
                            : 'chat_conversations',
                        true
                    )
                }

                {/* Login and Access Activity Pie Chart */}
                {has('login_logs') &&
                    chart(
                        'logins',
                        'Access activity',
                        'Login, logout and failed login · 30 days',
                        'PieChart',
                        [
                            'Event',
                            'Records'
                        ],
                        (data.login_events || []).map(r => [
                            r.event,
                            Number(r.total)
                        ]),
                        'login_logs'
                    )
                }

            </div>
        </div>
    );
}
