Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F30606A333
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=lNsSN9RJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZNiN-0002z4-Ew; Fri, 04 Dec 2026 02:28:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xZNiL-0002ye-NO; Fri, 04 Dec 2026 02:28:17 -0500
Received: from mail-japaneastazolkn190120002.outbound.protection.outlook.com
 ([2a01:111:f403:d405::2] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xZNiJ-0003UK-Gm; Fri, 04 Dec 2026 02:28:17 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fch3uSR6sgecmJQ8gbJXkwdI8Qa3h+1ZRkon1jkoIXYKBAqkakDUMn7GJkWqw7nCxMItXm68UKntImO7BsIrkmeQSJ6OXVyPyB6E4uXBVR4YluMuYxT7BXwsJyfxpNPBSb4DU47P3drLrfEPjVDfByvunpRI2KeeCSjEjR2T/9fXaIp/DLJRoVrsIsc/P1sUSF3WqCKypXg9790W1vJmJW1i228CZgPLLc0HcEVtQctGhfEh2i9/+w69/TPjrWRY3mM09eRk+l7kng3eLxWzoDlKxRdkOb24c0vxe8DiWrhAfEe/pyajL2Rbqb9aHtnlWIBp+u43F+6lsFvxD3f/jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3i94TkquI7AYv7s2NyPDZQhpDt3BSb8ijhT7bCaDjhw=;
 b=KXlaC5BqsfQsRxs+zK4YXgg02/1zKypxaiX38uaMF3ANSRMvBIMM49KL8HwhzQNunUCvqagwezJ6Qk8TSlvE2ChDuZdjZrHBzPdnDmwvsl5XnuoT5+AFH0gyh7hKyUTyQm2eE14TZNTWo6mh579N12by0gcw/7uiG7CdMS+Gha4bjJV5ZuddcGKjYrVU3keIJtZyLR6ORNe6b2e8Htxa2VjRd6EH2hRdoIDk50Paqq5Pjhhjho97OCH3PBX1aUWwWEEg3XcfIWrb4R+rBfBL74HljGAgT6K8HqPhk10DtgdUwsZFMjpxPC6MWZ23VgP1ekvGj+tCNPstDsWHA/6q1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3i94TkquI7AYv7s2NyPDZQhpDt3BSb8ijhT7bCaDjhw=;
 b=lNsSN9RJFi5uJeMHnBA5/fvgOEEGcs42dlbsGd0DEYKxoAszIQvJmblVhEtvkrMQmkWLQaH1/5ld4oSpjOFaQdJ0ZefpsaNI6YTEJFXIESyfq8mg4kqp1x4m2Rz0kR9ibmb1tWc1Mn6pzkZ5BL4zioRAbezpcUKRAaXlh3Qv4XGLQi/qWLvKqkuk735Pt4GOtt/tIw4HEJRNFkVLYCuEYVMR1mWjT4nl301LndcnQhfh8GHnHh7b8y28Hv2l3hvq2m3B8dQvciLHplb54rqyWDK/2iWWMwKctj5lu1BI87ORtQRaNbY2eye0KhCMUKrjOufhZexOKrP3X+ukEbKtyA==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by OS8PR04MB8164.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 07:28:05 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 07:28:05 +0000
Message-ID: <TYZPR04MB74914C3C4915EFA5D354B70AF34A2@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Fri, 4 Dec 2026 15:27:58 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: Fix mnepc alignment for Smrnmi
To: Samarth Sarda <samarthsarda@utexas.edu>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, qemu-riscv@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
References: <20261128191946.5054-1-samarthsarda@utexas.edu>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261128191946.5054-1-samarthsarda@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0051.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::10) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <cc7aa534-602d-4d29-aa43-687e89dd312b@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|OS8PR04MB8164:EE_
X-MS-PublicTrafficType: Email
client-request-id: ed49d7ce-1b4e-461d-aa5b-d300e8800bfb
request-id: f76c6e98-802d-4327-6688-08df51d822e0
X-MS-Office365-Filtering-Correlation-Id: f76c6e98-802d-4327-6688-08df51d822e0
X-MS-Exchange-SLBlob-MailProps: RlF2DIMZ1qUreO9dOhET7cya/2blvFTRYsi0p3AhnXrkItmQhej34mJkxzVNbcx3XsQIEaiLGgYYGiGI3PtiASMrgmmIe0SNxTAt5zSs3Gx8Hi8WXeaYMlPuAKSoiy+2RAd2f78ocG4m5QiZHTUvCQxsab1RzvEp8CdflYaqWEaGhxuTaguzlIguWAXPM4FJaE3CwHkmFQbZQ3hUkAlDTjyIngP6NetrnN1ZYQRGcYmCH7kz60goQeP/tIw7i7JAKvrUY+RbK/GlTPC/M6CiFrrZLfHuxz8O1c55o4sPuuqhB3Tjd2uaAh5aaV3/mUgRCcOmJxymhYSZdro+bCzM3OXoqcqqPv2ccfRF5baAK1070N7iCxfcYB4OdQqSl/wISEGKQJgTtjZgWrIaoKHAAhihrBt2dvEZUX69aVUGmJR0IVmi3hnXjxQ08qH1s+I+PosudalymXNgQ9lOs3/HAHQ7R38j0biK7W3H7DgMcRiAXZ7vDq9KdmZ/Db+yODG42jd0DZ3UVYN7+Bq5OmfcgLvlCG6Ou3TIqgBTLHScbH6T9VU4MhOmXr1bXXRQj9ug1jHexZBzphx1VwtH9rRw9tBUwnmgIAxXK/2G9mJ9zo1SlldDH+6eZc+OUL6t4mPTA7H4aPLmSMl4ru9i7qGGx41KiZZwTKuLgih/bz5/LkSdQq2Li0GeAo6qGz+uKfZSb2hix4MC9O0FCraAW7pqY67/ssMN7KMSSstuu3zbCdmExKA/HoZJB0euYYVTCOKwmbv1nYjhsmykVxS26J8dwqI517CERJv9m1knE0gtJMXmgQ8tOEth32zecHT6cgylz1WeAovhUKxROgDyGl2HZHXrRV4zhuRI
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|22091999003|24121999003|55001999006|19101099003|6090799003|5072599009|23021999003|41001999006|15080799012|19110799012|51005399006|4140399003|25010399006|8060799015|34005399003|4302099013|3412199025|440099028|1602099012|40105399003|10035399007;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ckdzdVVVZ0xaUGV5YjVIMHVwdVdNSzlGRmhNQzRoL1FuajBPNHFjREFqaHRo?=
 =?utf-8?B?N1FabWpNUnN0UmZYWjUvV2ZxYndScVRkb1VlVUhXMk1vMjVoQlZidDNlU1By?=
 =?utf-8?B?VC9nQmk4aHNwbGZsT3V6OVUxU05ReDM5TmhIbytONXcwWlhxVG1pTGE4UkhM?=
 =?utf-8?B?WWJVcytlQlozSUlCa2MxZkNVUGRYNnljZjhha0tYTEZBUkd4QmxocEgvQVZM?=
 =?utf-8?B?Smw2UXBYS0VCejRTWFpUWEIrbng3L0hkK0VQYlNwTndrMHhVaHhWYkZMcFJx?=
 =?utf-8?B?VUp5N29QZlhsa3ByNWRzalo5bzgwOXdVdnRiekVzVVkyZU9KVFFoQnAzMFY2?=
 =?utf-8?B?M2EvUDNvTTVrZ3NCMFFkR1V4ckFnT0lqTFVqNDJNTFlUWWNXdkJGT0NudTRy?=
 =?utf-8?B?aWFyQ3RUMVFJUEp2VTlPYmxVd2JMQnEyaFUxMXhCSmNEaXlXeUlSY05xbnpq?=
 =?utf-8?B?UFdkelE5UllrOG5acnVDSlJWNlFYaTBEZ0dINW5tUVVsSEpzV2VlRFlKd2J6?=
 =?utf-8?B?WmNzazJIOUg4ckhWaHhEdGc4RFdHWWw2SWR5OFN5ZVlnUENhQVp3dFNwRWdQ?=
 =?utf-8?B?SHIyZFBtcEVKb0VTZ2daMEp0TXA0UnZ1dmh6NU9NZ29RWVdmOEkyMUNGK1Q0?=
 =?utf-8?B?SEwwM3krNG9KVkhaWGVqSlptZVA5bGFsdHlrSFIwODhleWxXV1U5Rkp6cTln?=
 =?utf-8?B?YnRwVnU0SFBESVVtR3lua0hQQ0ZqUWZ5SzBqWEp1dENNeVQxQjQxem1Xa0lN?=
 =?utf-8?B?UDBPTkJrNjk5eERRaldjVmJhNGxaY2N6bU1ZT1ptdzJFbjhoM1loZmNiUDRp?=
 =?utf-8?B?aktYR2s3U1A1Nm56aThsRVU4bXFpNjRtNXVaYkdDdXhlYjAwczBtd3d3cDli?=
 =?utf-8?B?K09GOFZWUkIrbEtBbzB6SjFOWkFwa1hPYVRNN0p1NTMwWnp0R3FMTVgvSzEv?=
 =?utf-8?B?MzEzbXV6OWdGQjJTT3kxejJ1QTBtWDVTY3FxQ0p0ZTlRQWp2cGc5eis0K2Vn?=
 =?utf-8?B?WEhkZHcrQURFc01NcWtucUdpNGd2K0FDQW5Ybk8wWWhTZCtlWWlwRFZEeHNL?=
 =?utf-8?B?dVgyV0lIS281TVlKcmdwVkRNVk5HUUpmTnpoNkFoNndVYW9UMmpxTHNoRnB3?=
 =?utf-8?B?SDFlZnlHbWMySFRNMWlHYzdtUFhxRUU1bHBhelVZWm42UnJVM1hvN2gzZWta?=
 =?utf-8?B?UTYwdTBFZWJUU3l1SC9XeDRPWmNMVWRnUWQ1Y1BaUTJQUnZteVhLZ3NmeGdv?=
 =?utf-8?B?Q016Y2pQMCtISFVhaE85QnJsS01RUkxJUWxuUTVDYTVoS2JEcW8vaDhTYmZa?=
 =?utf-8?B?UXZuZDFpd3RqZHFKS1ovNkNhU3Z5a2s1UXc1MitFQS9ZNTg4cmxuNmxjYzJu?=
 =?utf-8?B?dU9ySnovQXJabnNNMTQwS09Ma1dOZzdaMG43bENTM280VThPdXdWb2JPVzFq?=
 =?utf-8?B?U253SnR0WldtMWt6OTlrbmwvSjFHeDBrQWZEc2tmTmhMdzZHN0oxRmZMSHFW?=
 =?utf-8?B?SldVZ3BoZzk5MDY0R3B4SGVPOGxCS011TjN6N1JWZ0ZkWVowZDdCRVBrTDJn?=
 =?utf-8?Q?e3QSUnEszqnv8XeL+vXeIrabw=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d3R1ZmhKZlhoZENBV3F6UGpBTUxJdS8rZXlWeVJLRTBjTEd2b1pjeStqYlV5?=
 =?utf-8?B?c21CR3Exa1huTHdZSERFQ1Jwd3ZxS1NxU0dIVnhtVkhGYTIvZE5ZMGEzREZ1?=
 =?utf-8?B?T0NrRXF4K2o3OERjYnBwcnVCaGlTdkRmTlpicDhWVEdCMmFzQVd0L0tlNGFB?=
 =?utf-8?B?U3VDdHFJdUpsSHBrUlBLbCtGU1ZPdlhvall3TnBrekhlUk52TFdJT2laWWxU?=
 =?utf-8?B?L0o4SzRGZWkvMm44TW9KNW5YWWVFS1MvUGc5ZHdKRzhQYnJ2RlU3NHRrdHlq?=
 =?utf-8?B?alBGV2ovYkdzVmhsZytqUy9PYmh3bk5vbGVpemQ2WDZQWmdUeE5rQTk3UmY3?=
 =?utf-8?B?eVlYQzVoaDZYaGJBNm1sYXhsMXBLcHkwaUYxMUV2cW0waDFBdmFHclZMZ0Vw?=
 =?utf-8?B?ZFZ2LzJRT0JOWS9qbkRac2xldnVJQUlSS1JheDJJNUtWaFlnZG9PazBlaXBN?=
 =?utf-8?B?MWFidTlWSDdTeUQyc2tFLy9GWGxURFg1Vm9XOEZ6UUhQSGtaano5a1dPeUF3?=
 =?utf-8?B?NUQvd0ljZ05Odk9wMTNSVThUcHlsNlFmSmtKdEdLRTZYWjYwdHgyK2dabDhD?=
 =?utf-8?B?Q1BZWEFQY3FNMlV3czAyNUdSbWoyeHZJVGZUd1RkeWhlWjJFMFpkeVdNU01M?=
 =?utf-8?B?REpRc1pwOWpLd3I0aEFLVy9qNWZrR2lXWVBHVWhWL2t2alhDVXRFSFdITGpn?=
 =?utf-8?B?NStJTkhOTzBBUWNKWFZ5WDRaWWJjYWltSnJvbmpTSE9qUzFSbjdmdW9ETncx?=
 =?utf-8?B?WDgxZXNETmtSMUhHYTFzKzd4TjMvL1ZvRmdidDJqSlRYSHlvYlh6WXExOWtF?=
 =?utf-8?B?NzNic3RtQk95U1J4R2F6eWF3R1Vlc25BdGRtMlF4ZmtZZ0hSQWFPQy9wVHBS?=
 =?utf-8?B?cFVEUmxkNzl6YmMyZUUyN25lRnlxQmpIVG0wM3hJZVRwM25OS1pDbnUxYWZ2?=
 =?utf-8?B?SWQ0V2hhUTlONjFSUHk3RGZLdWtQVFpIaVdPZkVRVC9ZWXVDM3ptU3hHQXlm?=
 =?utf-8?B?a2hiUGxMUHVDeWdhemQxU2pXeGJUQVpJVzhVZzhFdjlKbEQ1ZjNtSWJpbHpi?=
 =?utf-8?B?UzVjL3RJejI5VDlKdmZvK29UckhNSk5ZZjBCUlBselNlWEFkdFB3ejV3VCto?=
 =?utf-8?B?akRNWGhndVdLSDhvNUpGNVUrdEZXcnRiT3J6dUJkY3dhZFByeTZoWGZSWnZ3?=
 =?utf-8?B?NmUyaXVuMUhqdzRMZXBBSTZyU2lYZmxvc3hhRklUQkIrMXYremtNd2ltN3F5?=
 =?utf-8?B?MVR6VGhHU0Z4ZC83d2htZUo0dzZNSHh4WllZM1dmdG0xV2R3cUhUQTRwRDJU?=
 =?utf-8?B?a3N2dzJvaVFoZEtURUY5UEFwbFA5NmRJVFd6SS9mbHZxWitoWFNjeCtkWXpO?=
 =?utf-8?B?TFEvcWNwRTJZU0x2Y3RaTUlkUG54SGJyMWxsRUVkYTBsZ2NrQVlWUGtTNVBa?=
 =?utf-8?B?U3hteE00dEV0M2sxN0RESmRMMVhTRGRFRXpURUFnUGMzWWR1Q2tyOVJ4Yjg0?=
 =?utf-8?B?VjB1N01oa2ZQUjc5Ym5mTjNrQ1QvNW82SUtpV0NUVjNhS1F0TU1abHUvNWI0?=
 =?utf-8?B?ckdRQUdTT2ltSkFGUm1NeDBPVTBKQ2NmWXk5V2FPYXlCRnk4dkROVTRRSVhw?=
 =?utf-8?B?YlpqTkpBVFRFSm9tUkwrZ0R3QlFiYlZJUitneG1ZQ3k4R29WRVNhRnJTcy9v?=
 =?utf-8?B?N0hxOVNvU0hTNUVHUEZVQlNuRkI3eURJYWtsUERDMlZKZTNhbFFJVlduZ1pm?=
 =?utf-8?B?Zng1dUtOT1NWTE9OZlQ5MnB6OW9yeVZDaW1jVEJDbm82UTRuY29tdnkzM0Rt?=
 =?utf-8?B?VFUvZTkyUk5ZK0JtWnNhWVVXeXpGK0lpNVdRQ0lsVHcvY3QwQlZHK2NNVFJR?=
 =?utf-8?Q?ez9q8ZcqtWhgO?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f76c6e98-802d-4327-6688-08df51d822e0
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:28:05.7657 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS8PR04MB8164
Received-SPF: pass client-ip=2a01:111:f403:d405::2;
 envelope-from=nutty.liu@hotmail.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/29/2026 3:19 AM, Samarth Sarda wrote:
> When the RISC-V C extension is enabled, instructions may only need
> to be 16-bit aligned. Some RISC-V implementations allow software to
> dynamically enable/disable the extension through misa.C. That means
> IALIGN can change while the CPU is running. When switching between
> IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
> when IALIGN=32. However, bit 1 must appear as zero when read under
> IALIGN=32. The same masking applies to the implicit read performed
> by MNRET.
>
> Bit 1 of mnepc is being cleared permanently when IALIGN=32.
>
> Our fix preserves bit 1 of mnepc if IALIGN is switchable
> regardless of the current IALIGN value.
>
> Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   Changes since v1: Added a Resolves tag in the commit message in
>   place of our incomplete Reported-by tag line
>
>   target/riscv/tcg/csr.c       | 11 +++++++++--
>   target/riscv/tcg/op_helper.c |  2 +-
>   2 files changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..bd395a129d 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5752,14 +5752,21 @@ static RISCVException write_mnscratch(CPURISCVState *env, int csrno,
>   static RISCVException read_mnepc(CPURISCVState *env, int csrno,
>                                    target_ulong *val)
>   {
> -    *val = env->mnepc;
> +    *val = env->mnepc & get_xepc_mask(env);
>       return RISCV_EXCP_NONE;
>   }
>   
>   static RISCVException write_mnepc(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
> -    env->mnepc = val;
> +    target_ulong mask = get_xepc_mask(env);
> +
> +    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
> +    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
> +        mask = ~(target_ulong)1;
> +    }
> +
> +    env->mnepc = val & mask;
>       return RISCV_EXCP_NONE;
>   }
>   
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index f9c79fe6b9..001241cea1 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -543,7 +543,7 @@ void HELPER(sdext_ebreak)(CPURISCVState *env, target_ulong pc)
>   
>   target_ulong HELPER(mnret)(CPURISCVState *env)
>   {
> -    target_ulong retpc = env->mnepc;
> +    target_ulong retpc = env->mnepc & get_xepc_mask(env);
>       privilege_mode_t prev_priv = get_field(env->mnstatus, MNSTATUS_MNPP);
>       bool prev_virt;
>       uintptr_t ra = GETPC();

