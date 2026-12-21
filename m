Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B558C606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=a4GqHZ3p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfUjR-0002Wz-Rz; Sun, 20 Dec 2026 23:10:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xfUiN-0002Ky-Qu; Sun, 20 Dec 2026 23:09:37 -0500
Received: from mail-koreacentralazolkn190130003.outbound.protection.outlook.com
 ([2a01:111:f403:d40f::3] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xfUiL-00077d-0Q; Sun, 20 Dec 2026 23:09:35 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rhv5uRyDwpJ3WoJB9wurSbt5CQQtJdnu9deRE21S3IqbQuYW5VOn3jXhGeH9MoyVpx+l7f4VgH9RmP8zUIylkcRagtJb6qJ2aOyQSVBp4jnOYbo5fa3vj0Tl+uMsWvdgtM1uosGvPugJnqlAmRl6EoYMdtDLyMTqA/tS2C1Pbn+PgK1aruiLQa7DVu70v7+Ajy3LdHCB2BXYtLOcYw8uWJu+mpCwQNQrmSvMmazL2xtJce3HpGkZIQ+B4Gr743vqHyueqgg6S5OicNaUc7KmriQN3Uxq6O+4CUSRfv+Z/WzbAimIeqjMs1Qhz8+K9agMTofOLRQQxIGuDlijz4iWmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QkpQx0ZdGqUyiZdutJ/9H1Qo8NAXnWto7T4nFR4fyjQ=;
 b=cdd0qrrfRbqm4qrG4fNbBJhh+0x3v8we1D4Cwuw3V2/nvC6yE5P7p7GFCv66OjriZPVkzcRwEhzjP7VvPq4tUcqD+dfm9CfODHgs2njuhTYxolAe++e1uDJvAfxiA8dLaxiMWS3f6JV+mJpXHd7YWlIxawt7gvMoA/hB8Lk4E2g8828D9lg1wVC9Nk5c2cKhVf9uX/tZW0vap115HPrJG+B41jZMKRacde5PAX0X6GmtgeiAo3h38xs6fdb6ssBx0atv8zQb+3H9J/iS9hwKne0hCokYGu0DzgHedrdjmTsnvBogYnNoRk4D35S3m0F03cUKjj2VvkVtXh9DwuwMbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QkpQx0ZdGqUyiZdutJ/9H1Qo8NAXnWto7T4nFR4fyjQ=;
 b=a4GqHZ3pIhK8Qxw+4lHAZXLorvbojI3rRqRUUciU9PM4t1BGtcFr0OqXF3Dm09d3/cMxxlxZw7SynjWm+Vf2A6ZrqRdvUaKZzF+230d1FzzO6IOfFcMx1o9jdt8T+xQXevL6B+HNpb+CqdK+8Q+wSQ/AB+OFRCvDLIN8NSDPo8gU+V7CVNBbvWbMG6Od2SE92khYh0BIDh25AV029mYqknB8ZdjO93T0GPlcplP0eyu69EdZj9V6uAocpsLEQ+ISteF046rVDLClCyYl2JBWpT6R99sfX8fTT4UeUSJ6w5I0JcMbMSxQmhE3KdULe7Bl6j4Gux+6RkpVaOSd/eHauw==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by PU5PR04MB674104.apcprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 04:09:24 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 04:09:24 +0000
Message-ID: <TYZPR04MB74915695B7301E074F47CE18F3592@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Mon, 21 Dec 2026 12:09:16 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] hw/riscv/iommu: Extract MSI PTE fetching
To: Zephyr Li <fritchleybohrer@gmail.com>, Palmer Dabbelt
 <palmer@dabbelt.com>, Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org
References: <20261221034616.383731-1-fritchleybohrer@gmail.com>
 <20261221034616.383731-2-fritchleybohrer@gmail.com>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261221034616.383731-2-fritchleybohrer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2P153CA0005.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::11) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <fa3185e0-fcbb-4b09-9751-71d17a8713fa@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|PU5PR04MB674104:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4f5b0f9c-603e-4ee6-810e-722a22f81886
request-id: 4c5c8316-d49b-4c95-5a98-08df5f1831c0
X-MS-Office365-Filtering-Correlation-Id: 4c5c8316-d49b-4c95-5a98-08df5f1831c0
X-MS-Exchange-SLBlob-MailProps: 7J/vb0KDx3j4EGtrWC76yZtYjXYOkK33AqT8KsD1yLLwfgWpS9Z3a8AOOpewTPzRenf8/RTNxBNl3g91HJIn2DvTXiuo0GHUghdZPdg8ITVq0Yxm+dw5QDf2l3JZUa//a+hEpq5IYUTuKNPm8DejTa3qkckdHvEYoZcipLDg8mDRep2ZOq7q7Ldoa/Z3r7GKYjWavn9/MBZsxjkNPEgeRZcy+vEHZWOloziloPVSBB3UwoYbLCW8cowO7s3NVhC4f/IJAONrPN4DlFzM75szP+og8rw0OzzFv4xjuXvS2AB2ee9xuLMj7Ht+jsXd2lPyoIcZbfNzkn7Bc11Aey/oGEN1Gp1s363mluYnnYO9K//H4mkBnZyInCkf6/5ZmxaDku62yb1tAJU+TzpJcIeYrOS6Wxcu9xn3IJtaViESKjnduOG+Ksv9tMnGCKgUZy4fOx4WU7+i0JCmBR3ldJzsZ0FMKaGs3z9GQ5Z7+KklueJrI48DReHKIdJWFiXoisOhXeGNaJUNzkMJtQumCLD0VTpgK5CJWbC4Z6kDoOm8lXkAvV6LwEgQxURWFTznvV3YLalGaVbZMoaN+8YvM7DOFUcdroOB5+TDsiP3CbYMM2Fxi0e3JBZeedHRNzFtZLWXYmOZCUmfNC9IT8H7A04B321F1cKsStsPDGsBzz/TD9q9xCFaiq7zaF03bV7kpw6/R4p5ZAQU1ZauiFJJqLj0U3G699Xc/vR09u12WlxP2vFv+jfbyU95ux/NSWP1Ru5jHnQYAgjSb4MpqAqAz93hkUqvvNamE5Ocxyauv+QCDEk=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|19110799012|55001999006|25010399006|4140399003|15080799012|19101099003|23021999003|5072599009|41001999006|22091999003|24121999003|6090799003|40105399003|52005399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bHZuU2dGMFQ1MjhCaTVCSk1Id3NONFBydDZMdWNseklKVjhrYWhYbHhRUVBm?=
 =?utf-8?B?M2ltZG91Rjd1ZGtObHFaUE1vTExnS01saC9RNzN6ZzN1S1RMUm5aOGJJc1Vq?=
 =?utf-8?B?NUpvWC9GeE1icmJRN09HSFJOYkkzL2lSdXBZcUdncHM1UE5kckFCN3paSmJx?=
 =?utf-8?B?bHNiQXA0TmdHTG55UmlheXNJdmRZMjg3TVdUbjEzSmVGQlRVUWpFYkk5MjJk?=
 =?utf-8?B?aVZsVG5mK3dVYllCQW5SNFBrWHpUclBFNWVrdEptVERHU2toY1g0bTdDZkVh?=
 =?utf-8?B?MytyNXNGam5jZHU5bUsxTFdmcmp0REFWNnBrcjNmUS81UlJzdk4wdTRGOGRn?=
 =?utf-8?B?S05aYzVDNThNRi94NTkrK09wTHZMSHBHMFpmSTB1RXJwWTIzbFBpRkl1VWIw?=
 =?utf-8?B?bStWVEJoQWNYcHBsQ2lXdzBJS05XeG51OWVpeWxNbTBYQ3VQN3VTYkxQaEFj?=
 =?utf-8?B?dm0vK3dNM2tCOHlDeHlyb3JWblV6ZDI1bWJxZnVIWXlCM2l5TU9INkQ5T3dr?=
 =?utf-8?B?QUM3eW5tbEZYa2NMdFo1WEsxZGdJOG9OTzdtYWpZeXV5QXA0d2E3aExDYloy?=
 =?utf-8?B?YUFPWm55bGhCT0ZkVGZBNStua2d2dHphWkRiMjdNWCtJeTJsdUU3d2tZQ05i?=
 =?utf-8?B?Y29IUmhPVldxYldjb0VaVDIzM3VFZjVJQ2NwOUxPak55bnBUVVZCMnpFZkhq?=
 =?utf-8?B?ZGFMdEpINFhDSmhzTzlJYmxWcjVLQWZVaFFid1huYmlBM3NRcEswRzFuQXF6?=
 =?utf-8?B?S0pydTBlMnNPTE9SSzBESmROR2J5MlptVTRMV0FScEVNTTk5dURPMmFDSVBk?=
 =?utf-8?B?NXhlWDJ3Mi9MQ1BENXh0TVJONnQ3WkRGa0swUjNDbHRGcFNheVJHWXlTbEhs?=
 =?utf-8?B?V3VsSW1rckJTd2ZicXVSS25xN1FKMCs2cTh0TFhiRS96Zmh2MEZHSGdqSGZH?=
 =?utf-8?B?eDI2K29lWjU2UHcwQ2h0QTVLMzhBZWxzWkM1cm43NUtWYUU3STcrRlBySEto?=
 =?utf-8?B?N2Z5Z0NMMllxSVFRTUZxZCtFTFRzaWlLTE1ONW5ReDJkUGVSYzc0MytUZnBD?=
 =?utf-8?B?b25udzZjWC96VnJ3L3M2djdxWUdFY0taVFlJUVM3Q0FxWXFpUE1aWHJiaFJD?=
 =?utf-8?B?V1B5dXpTNmc2bE1sY0tsTzF1bzNsR0pOcEt3QnZkdXU3K3NHWnU3VHZYSytn?=
 =?utf-8?B?RnB4U3RJRFdmZnhHRkF0K0ZMNldsQXBYOGRkU1dHaVNqTm8wQUsyU29scVI2?=
 =?utf-8?B?cGpMUllFUFMwYXlPaERwakw0YlZiYlNnT3FUeEFDZGU3T29hanNreGlvY1Nw?=
 =?utf-8?B?MEdySzZubW9ZN245OWVYdnZPeDREa3ZlaERXaGFQZ2YwUUN6eHEzVUpxdkJO?=
 =?utf-8?B?c2k5b2RoY0x3WGQvWnQ5NlNXTWtNQjBqejd5QmhhbFlUaEU2djVCWDVkMnpr?=
 =?utf-8?B?bjgwTFhtR1AzRW5NaitENE9NUXJ5Y0pSTDNidDZ3PT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QUkvSW1lYTJoay9XdXpqYWdtUStOUExCT2FwdnZLNzRKL3dmVGhBWkxwTjV5?=
 =?utf-8?B?WlFJcVhmVWlBV0M4T2hSZVpha1NIVGFPZEh4aFh2clg0UDhndmVSc0JMck5j?=
 =?utf-8?B?L2pYL0g5YkRsSTNDU0YrejBpZWJnYTVWTllsM3VCU0cyRjU4TGtZc0xua25J?=
 =?utf-8?B?OHlDbGJ6U0psdlVsOXdBaWt5dU1wcFFTTjZGckVNbkVrU29FTkM4bXlvQVVn?=
 =?utf-8?B?U05tT2lRV3liWWxhOXFUQ29wcUFlVmloOWhSRU9mMWYzK3lCWmt6ekMwTTl5?=
 =?utf-8?B?akcrSXh0aEYrWnlscmVQVWFESXZBL0pmcnNGbU5ZL3dCVkw5eHJ6dkN2TjlP?=
 =?utf-8?B?c3Y3UlVOSnVCbmppY1F2U3pxRWNYcUp1MEhqYWZzNVVmblVxNG9sanFGSkZv?=
 =?utf-8?B?SzJnMU93M1BjV3kwRktFNkdraGc5emRTTGFwTmtvVzVSMDdCVkFpS2xGOGZB?=
 =?utf-8?B?TG1KZUdVRTVQMkh6b3lLUEd1N2FDTXNoY2VPSFBPd2NzRWFkMERoV0N1Mm5q?=
 =?utf-8?B?Wi9JM1REQTNDdzNGR2xYd0NUb1l6eGtndCtxY2h3bXBTOGg1UGZwYnVtT21y?=
 =?utf-8?B?SHhtakRCM3o3VTJTbkJUMFc3V29wR1VSaUhBM1lZalloZ2gybFJVeVhja3VR?=
 =?utf-8?B?SXZTWEU5VFdSTHh3SWIrQVplU25YUjVaMkJFOGplVzdoS2ZUbmRpNk93eVVu?=
 =?utf-8?B?ZXFoS2FkWEJzQTJNZlg1WUlTQ1ZQbjFLQUJ5dHBLQ1JTNTU3Q1EybXNCM2lX?=
 =?utf-8?B?ZGxKVm9mMkdrU1Fnci9IT0lJeUJWU0RJVzA1RkExQVo4Y05nL1hoUmMyL3dC?=
 =?utf-8?B?Yzl5N0srWEhkd2MvTzNCRG0va3BrbWFGQ0ZYNS9QUTJ5cXdWdTRzczNQTlpj?=
 =?utf-8?B?N0twSUd2M3drWFRtUEx0eWg0eWp5RjNaSGYrcHBuWWNXYXgzLzVZeTVDc2FN?=
 =?utf-8?B?YUthUEF0UDVHN3d6YllwYzhYMHcrZ1U3NDNPNnpwU2oyNHdHR3hFc0NmbHh2?=
 =?utf-8?B?OWY5WitEWDZMMEY4RjBOdUdpVUdGZG1OdmRzanIwNXNxMmlUL2xGWERKQzc0?=
 =?utf-8?B?Q3R4ZURTRncwa0NTWGh2eXNvejQ3ZWwyVTFsVTlqVkF2MVk3SERoSTY1aysz?=
 =?utf-8?B?TytUck5qUWxOdUVXVGJ4enRoNXZTM1NTL0FpWHg1bWtoRTZCY2xHVUMrSTd6?=
 =?utf-8?B?dkdpTnN0dzlRNUxxNnkwdWdwWkRkRzVPWTBNbmZuZEc1RkpMNFB1c0RHRDJ6?=
 =?utf-8?B?dFVGTGdiRmJQaTRDZWw4MFBwUlBjMlR2Qng1bVZsUytRS2E0bXB1Tkx1bEQ3?=
 =?utf-8?B?Ri9GaWNTallBeGlDM200amhFVnJ4akF3czJFVGtvb1pRK1orQ0ViYVp3a1BF?=
 =?utf-8?B?ZjEzTVFISVdCVFJJTGVzZjAvOTkxUVdRT0IrVHZnY0o0TzQ3eWcwZE8yd0E3?=
 =?utf-8?B?endnd2xGUVRDOHVCeXFHVG0rY0lJMkd2Z290OFh5Mlp6NEg5UzZPQnhhbmcy?=
 =?utf-8?B?V2h3QkhrbW9jU084N2Vjd2NpQmJqQXlPTTB6MWxwSVdJTzlkWDhJUG9nbGxY?=
 =?utf-8?B?TkY1Ni9URFBkM2Vybi9BVFI3V3lHMDFXRWhHeGlibm5zV0tocVl1WHpSMWFk?=
 =?utf-8?B?ajJFYXhubTVyZW1sbldheStxdkFTSmtZNHJpTW4yL3VzNnhUdWZjR3hHUFY3?=
 =?utf-8?B?T3I3ZENYNXpYKzZvTWdQUDd3TGUzME9ENUtMbHFRRFREd1o0Mkx1VEZLZk1F?=
 =?utf-8?B?SXlUd1duY2pGODZPdjVETzJFL1o3NjFhcXJLZEpxMnNDSDR4SXk1V3B0dnRG?=
 =?utf-8?B?U25hQUNUQjEvb1M5Yk8vVGlGRWxsbFRJT2EvYXNmVXNQSUwySHJYY2RKdHNN?=
 =?utf-8?Q?mUSTXDdspF24J?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c5c8316-d49b-4c95-5a98-08df5f1831c0
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 04:09:24.6006 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU5PR04MB674104
Received-SPF: pass client-ip=2a01:111:f403:d40f::3;
 envelope-from=nutty.liu@hotmail.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/2026 11:46 AM, Zephyr Li wrote:
> Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
> into a separate helper. This allows the MSI PTE parsing logic to be
> reused by register-based debug translation requests without delivering
> an interrupt.
>
> No functional change intended.
>
> Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   hw/riscv/riscv-iommu.c | 75 +++++++++++++++++++++++++-----------------
>   1 file changed, 45 insertions(+), 30 deletions(-)
>
> diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
> index 5209ed2..7577041 100644
> --- a/hw/riscv/riscv-iommu.c
> +++ b/hw/riscv/riscv-iommu.c
> @@ -641,43 +641,37 @@ static void riscv_iommu_report_fault(RISCVIOMMUState *s,
>       riscv_iommu_fault(s, &ev);
>   }
>   
> -/* Redirect MSI write for given GPA. */
> -static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
> -    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
> -    unsigned size, MemTxAttrs attrs)
> +/* Fetch and validate an MSI PTE, leaving fault reporting to the caller. */
> +static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
> +    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t pte[2], int *cause)
>   {
>       MemTxResult res;
>       dma_addr_t addr;
>       uint64_t intn;
>       size_t offset;
> -    uint32_t n190;
> -    uint64_t pte[2];
> -    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
> -    int cause;
>   
>       /* Interrupt File Number */
>       intn = riscv_iommu_pext_u64(PPN_DOWN(gpa), ctx->msi_addr_mask);
> -    offset = intn * sizeof(pte);
> +    offset = intn * 2 * sizeof(*pte);
>   
>       /* fetch MSI PTE */
>       addr = PPN_PHYS(get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_PPN));
>       if (addr & offset) {
>           /* Interrupt file number out of range */
> -        res = MEMTX_ACCESS_ERROR;
> -        cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
> -        goto err;
> +        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
> +        return MEMTX_ACCESS_ERROR;
>       }
>   
>       addr |= offset;
> -    res = dma_memory_read(s->target_as, addr, &pte, sizeof(pte),
> -            MEMTXATTRS_UNSPECIFIED);
> +    res = dma_memory_read(s->target_as, addr, pte, 2 * sizeof(*pte),
> +                          MEMTXATTRS_UNSPECIFIED);
>       if (res != MEMTX_OK) {
>           if (res == MEMTX_DECODE_ERROR) {
> -            cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
> +            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
>           } else {
> -            cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
> +            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
>           }
> -        goto err;
> +        return res;
>       }
>   
>       le64_to_cpus(&pte[0]);
> @@ -690,9 +684,8 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>            * defined.". We'll abort with cause = 262 for this
>            * case too.
>            */
> -        res = MEMTX_ACCESS_ERROR;
> -        cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
> -        goto err;
> +        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
> +        return MEMTX_ACCESS_ERROR;
>       }
>   
>       switch (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M)) {
> @@ -713,11 +706,40 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>            * In other words, bits 62:54 and 9:3 of pte[0] are reserved.
>            */
>           if (pte[0] & (GENMASK_ULL(62, 54) | GENMASK_ULL(9, 3))) {
> -            res = MEMTX_DECODE_ERROR;
> -            cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> -            goto err;
> +            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> +            return MEMTX_DECODE_ERROR;
>           }
> +        break;
> +    case RISCV_IOMMU_MSI_PTE_M_MRIF:
> +        break;
> +    default:
> +        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> +        return MEMTX_ACCESS_ERROR;
> +    }
>   
> +    return MEMTX_OK;
> +}
> +
> +/* Redirect MSI write for given GPA. */
> +static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
> +    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
> +    unsigned size, MemTxAttrs attrs)
> +{
> +    MemTxResult res;
> +    dma_addr_t addr;
> +    uint64_t intn;
> +    uint32_t n190;
> +    uint64_t pte[2];
> +    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
> +    int cause;
> +
> +    res = riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause);
> +    if (res != MEMTX_OK) {
> +        goto err;
> +    }
> +
> +    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
> +        RISCV_IOMMU_MSI_PTE_M_BASIC) {
>           /* MSI Pass-through mode */
>           addr = PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN));
>   
> @@ -732,13 +754,6 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
>           }
>   
>           return MEMTX_OK;
> -    case RISCV_IOMMU_MSI_PTE_M_MRIF:
> -        /* MRIF mode, continue. */
> -        break;
> -    default:
> -        res = MEMTX_ACCESS_ERROR;
> -        cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
> -        goto err;
>       }
>   
>       /*

