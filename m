Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE50606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 04:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=CLTdA0FW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdgz2-0006IA-Uc; Tue, 15 Dec 2026 23:51:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xdgz0-0006Hn-VP; Tue, 15 Dec 2026 23:51:18 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xdgyy-0002FK-K6; Tue, 15 Dec 2026 23:51:18 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r4Kamns5bBLBJTBXikUzABpeR4ZX/Y/8KeBd/NKAGZNSxp/8+qebRNh0X7tiMEiBVo/aRv9GrVoohmcJ4yskA1sMIVJ/wOTSFY4AEvBu+NDMS8qSo/+BzoohI4WCLd8de1NnQXgcaxLzUldp21ycZBdAJZzV6bRKVkpV93tq1wPvxFroFLJBv2LWnbt1YtBRPHeESjGu9bjsbl8NjdquIHYWv5Vzijr4i//RF/LMs/wjR80oLE8+n0lF1n7JyUqbjPdFCRJyGXlyGegBIOHN4grUNAhZ/wX/w4iqhO4zOZq1RQLcE25xh35ImDCOqY5SoVxXWesgL+7fOvL1quwj7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z8QSG0HZIDgK26XNHxW19XEPRumSZTilk5w77l0F6ys=;
 b=bltBZXxSU1ysRPZ+LghiaJEJhVLkp+Pwj8ZbtnpXip4YibCc5F2IUqE9YuYByl+Hz8ryh0mTNwITu7y6uT4YiIe8UA2+DsxDY5IpUqFZrVwPgpSQ5vmNlCA/ce+lNDb67cYJP0/Vrlnh/mCReCAPym8cYP65SUb5buJn67qfBehFYf1GDKpHBrhqNLA853KVErvbCW+/8TQfrswe00LPevBz4hYd/QU4siPr7YMn41K+AZnNCq0dno5NCAjONPTIkqM9K89ZtvR/UUAAVlOYxj/F2BK6a4anfkyCa5Sq3KbsRJQRyB+xXBNO/e4xfty9nBl5vfW4P2yOoVR67h7d+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z8QSG0HZIDgK26XNHxW19XEPRumSZTilk5w77l0F6ys=;
 b=CLTdA0FWAAQz1ftTgE7oWP8ZJwpscLR5VQstcyoktyGEaPW6YdfOh3DZ++iCv0wKFWl0wruZR+336eSQAavL9jbx49zRpds9i7OQMJxG4J2836VBti5XC36gm3gB2xfXRrb0svC8mbhvwxcxGHBFdLOpsllhamPUZ32Hab7Z1y55weTT2kk7aO2txGsP4UsjUsUK1suebFGU2bpomnSt19W8FMJwOyB/WtXoqDpZjlopo7jyvZqF9AZBaFSpxu+SaHv5wJk4bHTsYw+ilpNf1zHt6XBu8G0Rx/qIHe0sFZkj9QXKyETP2FT3rBMQC4CjLf7KaRm0ImgF+3r7JrOlsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SI2PR02MB5684.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 04:51:05 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 04:51:04 +0000
From: Chao Liu <chao.liu@processmission.com>
To: WX Chen <wxchen0913@gmail.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Tao Tang <tangtao1634@phytium.com.cn>
Subject: Re: [PATCH v3] target/riscv: use gen_goto_tb for vsetvli
Date: Wed, 16 Dec 2026 12:50:45 +0800
Message-ID: <20261216045047.25381-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261111-research-vsetvli-direct-chain-20261104-v3-1-8d3a18474a68@gmail.com>
References: 
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0284.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::19) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SI2PR02MB5684:EE_
X-MS-PublicTrafficType: Email
client-request-id: 04f7d80d-9701-4012-b157-4316852af5f6
request-id: b90015bc-1ae4-435f-06d1-08df5b3030f1
X-MS-Office365-Filtering-Correlation-Id: b90015bc-1ae4-435f-06d1-08df5b3030f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|22082099003|18002099003|261028144727099003|261022075727099003|10067099003|261026140227099003|260925022911599003|261021121427099003|260925021911599003|261021123027099003|261022105027099003|261026121527099003|261009223027099003|260925021311599003|261102123227099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 9/8pREYd9K5IfGhRBJXfvRGRN4HPggcZ/KwVb07OWOyjdBH7r1vghh/jjgh3+ZTV8Y5Vq/ECZVpPjXGQnACzA/ek7+hTwRC0nq+hswAB8QeOgq51XTT+X6c1HPnUtfJQhSIulyTqEit9s++oRGhZ2wj4XEM9IwPyzePM8WqW3jUuTGwIdBIFv0TP8nSHQaAf8xZoQQJKrd/BIL9TNdyWNR8X/CYRA1Y37GwCyU9+rn/jy5RVNh8t1SinxAUHzQLYmN5aX97qo4QZ9UjgIXnlachLr7ODebGP57aSt/AH3xlbW8YmhhS7XDbctyE7vGQVxaGDyAAROEvh5W3jY6t/WNom6V9A4kShPv/vQoRCo7ILzzXJGJBIP3U4Jcz9NtnuScHwbEWJGc3SZIqAmYxQuZ8KwyDkx7q198zbRaMEURfpQye8JeMp58ymSEKD5fuIODwTANFzjbd4d8jtNK/0YXeFqPYf92h/nBMUP/QVmJa9q5JmkYiS0EkxovJ6mGbWxsrM70CrqGdIHvyPHkDk0mnDQFR1pHAYVsXYGQ8l3JMiKMnymqvzqpEd+i93xnF653ck2jiHcp1mIopncCijPvAM87YgfzTph97K1mkEaDXE2DU3j+t11R/A2j+F2bTL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(10067099003)(261026140227099003)(260925022911599003)(261021121427099003)(260925021911599003)(261021123027099003)(261022105027099003)(261026121527099003)(261009223027099003)(260925021311599003)(261102123227099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K2Z5bFBEY1Y3Zk05U2hIMzdxRUxQQTVoeUhvMkNGTERTdnhDdVpUSW5tcDJD?=
 =?utf-8?B?Sk5GRmM0ZzhUY1I5K1ZOTTREdDRZN3k2Vng4SDFFaWFKbldWR3c4bG8wRnAw?=
 =?utf-8?B?STQwOGUyRWZIUE5QSE53L2JBcnpnd29GT3ZReitNSkk1TUVhaUFlejdrOVdM?=
 =?utf-8?B?aWpBbk5HZ2ltRStsYXpaUkw2K1ZFRGxYU3lQczBXakNCYkxyNkRFb2Vndkoy?=
 =?utf-8?B?N2dzSTRzY1BWM3htSlE2SVRIS2xSMGc3b1hlb1FMWGRWalFJYjl2RU1UVitZ?=
 =?utf-8?B?NkVSLy8yOEI5VDJHZWRmeUpNZkV1eTN2SytsUGN4MVRKTCt4eGtzL2d3TUZs?=
 =?utf-8?B?cHNMSjJwWUpqWTlhaG5zcVJVS3hTZXdlejdkODN2WGFISUNFVU9PVk9tUWxL?=
 =?utf-8?B?V25FUjNic1I1Y0t6aE5Va0NxRHE0VW45a1BMTzFqeGtBQTJKdHZuUU4vcjlC?=
 =?utf-8?B?YTc5M3FUUS8xUVBNeDJvT01OeDNoV0FRK3pHcDM5ZTA0OUxjLzh1SWVmTUMv?=
 =?utf-8?B?OEx4eG5WcnlBVEF6bVI4ai9XN2NWSy9VQUtZb1lhRDBKRCt4N2c4NEhmSEJp?=
 =?utf-8?B?YlZ4UHpXZGFjTmFGbnRlUmxsWXhuVDBUVzZDM3pNVGkwczV1RHU2anJhTFI2?=
 =?utf-8?B?UUN3MWFBcmpQMmp2VmZZd1VFY1FOd3VBODZkcGdlbjV4dGJkMGdtSk5IRjQz?=
 =?utf-8?B?cXpLamxOQUJ4bEZPMlJjR3NZNHl2TlhpakVSWnZFMm0wK2tzNjNMVU5JZU5R?=
 =?utf-8?B?WEl2c2p1TzdqZVdvNkJOQm82ZFFJeGw1ZHEwRklla0FPT2k5RWtNT241MmU3?=
 =?utf-8?B?eWtIZTZOT1NsU2hpaUR1ZnhJWG9hY2xOT2ZSNnYxUzVWeG9mVS9mZ2JZRDkw?=
 =?utf-8?B?eDFldlNoWGtKcmZBcVRjbUxoaTltcTBYTFR0U2tXWXAyTmMvQ1JTV2tYUTlE?=
 =?utf-8?B?ZTloUjJ2YldZLzJWREVWWVpSRmdnMEJHSG9mdVZteVk4VGhrT1Y4NzJsS0dB?=
 =?utf-8?B?aHJvUi9hNk94L2Nwcml1SElkQmZiR3doM1BOT3gwUG5KYnJyMUNIcytwWVZH?=
 =?utf-8?B?cU1HdlFrV2xSWGpzT1h0aDVNR0x5R0Z0OTF2TEdHazBHVjhVZWdpMXR1RTF1?=
 =?utf-8?B?MmpWa0FwbUFGWUxOdktmaVdmYXYwVGhlb0RBcTJVNnRIL3FUUnFMeHNta1Rn?=
 =?utf-8?B?MWYxY3grYjVvd3BQa1Q3SXlIRUtRaVE2L0FZVUw3UUt3cVBieUdWanduVERM?=
 =?utf-8?B?WjRiRXRFYlk5OTI5Qlc0ODY1K3hFRUJOWEJuS3ovYkxYQUdpL2lFYVV5OXcw?=
 =?utf-8?B?MUNtaTM3THZxOG5Ec2RtMmpLa3dmSjU4ZmxMaUNOSmZJYmpFbGdQYnV3RnFN?=
 =?utf-8?B?ZEFjRWN3UW5JWFhPaFFvbmR3RElXRTZHT20wMGsxYitqdlRTVkNZSmFlcXlV?=
 =?utf-8?B?TzZyREJGdWhCdFRITVNnRXVFL1pLWXdHNW5CTENhUDdPZTRWelFkMlUrbUhm?=
 =?utf-8?B?OFNCbE9PVzN2WVc3Nmt0TFp2QWtKZjdBb1FNRzNSdDRPYm5YUzFaZi9UQUxN?=
 =?utf-8?B?bmd3K29SUGtxSUtPZkFVclEvQlV6MWFFb0JsZ3R2blNnMUxjM3JjZ3p5d2hQ?=
 =?utf-8?B?c1RNMDJTMEpITE9ZWDRQNm9qQTc3N3c3MXNIajNqcXRWaFF6S2cyUjZya0VD?=
 =?utf-8?B?ZnhybGxZOTVpTzZQNjNBYy96bTZ2d3dybHduMmFsamFMUlozWVU1UXZseFA2?=
 =?utf-8?B?enhKdWMveStmd0pYbWlCZ2VveEt1S09XTTdEazUzVDlndUYyYVkwSVdSWjdJ?=
 =?utf-8?B?aWEvM2tLaFlWYmhGczhmRFFDRE00NERGVjFMbmJjdk9YOENWRlMrNU9xc2Ny?=
 =?utf-8?B?M2F5NTB6Mi95cS9UZ1ZLTi9wL2NPdjkvUmYzaUFWMTRlaFBwZHEyVk8rN3lj?=
 =?utf-8?B?UnpzZ2p0ZnRMa1JqbmVUd2NlY1VWM012UGI0M2grclVlVlg2NnZYZHEzNEZF?=
 =?utf-8?B?VXQyYWhCclhseEtOd1VwRkhiMXRjUnFacG5iUncyaW1UaWdhSnNOSzEvdmN0?=
 =?utf-8?B?NWNNK2NhR3hmSG93TTBGUjBFc1NMVWl6T1VFaVgzN0ZXeWpDbi9rNkVLdlFC?=
 =?utf-8?B?SXRjWloxNlZ5ME04TkY1T2pqSUFlbnUzNnNZZzRHQ3N3aDdtV2hZUDQ4WVRT?=
 =?utf-8?B?WVllZ0ZwS1VSVnlseGJ1ODZkY0YzTW01bFJqQjh5bFBaNklxZlgwZ2h2OVVY?=
 =?utf-8?B?YThFTGtpMldVeGQwYnZibkcyNGduREhrTzMzaTJ1ZXFuOFArRFhmWTNPMENw?=
 =?utf-8?B?TER5REZxdWNwVGtHUXBqWlRwUGZEQXR3djlkNlRuR2U4MGxpVUtWSlJGYjJE?=
 =?utf-8?Q?Z2xWYt5cDJMWVS2k=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b90015bc-1ae4-435f-06d1-08df5b3030f1
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:51:04.8835 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VO8WMtEYarVKBfY63phtIlDoR6oHRLnpPB+2IYffMecTg/G5V3pLmHoYBUiZR5oEn0C2xIkdS6u1LAaHwPbK6/AjhUrWvmK9TR0FoqBU0Ew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR02MB5684
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=chao.liu@processmission.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 21:40:24 +0800 WX Chen <wxchen0913@gmail.com> wrote:

> This patch uses gen_goto_tb() to reduce the overhead of the
> unconditional lookup_and_goto_ptr() exit currently generated
> for vsetvli.
> 
> When translating vsetvli, the immediate vtype provides information
> that can be used to optimize the exit generated by do_vsetvl().
> 
> For the vsetvli forms optimized by this patch, the immediate vtype and
> existing state update flow determine the other relevant translation state.
> Only VL_EQ_VLMAX can vary with AVL. This patch therefore uses separate
> jump slots depending on whether the returned VL equals VLMAX,
> enabling direct TB linking after vsetvli.
> 
> The register-vtype vsetvl instruction retains the existing lookup
> path, as its vtype is not known at translation time.
> 
> The package benchmarks measure build time with the RISC-V cc1 compiler running under QEMU,
> while the dedicated workload repeatedly executes two vsetvli instructions,
> alternating between VL = VLMAX and VL < VLMAX.
> 
> benchmark result:
> Dedicated workload:
> | Workload | QEMU | Runs | Median (s) | Min–max (s) | Wall change (s) | Wall change | Wall / baseline |
> | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
> | vsetvli-chain | baseline | 5 | 2.154520 | 2.145543–2.173475 | 0.000000 | 0.00% | 1.000x |
> | vsetvli-chain | candidate | 5 | 0.492811 | 0.489481–0.499191 | -1.661710 | -77.13% | 0.229x |
> 
> Perf of dedicated workload:
> | Workload | QEMU | Event | Samples | Symbol | Symbol samples | Overhead |
> | --- | --- | --- | ---: | --- | ---: | ---: |
> | vsetvli-chain | baseline | cycles:u | 2151 | `helper_lookup_tb_ptr` | 2007 | 93.58%|
> | vsetvli-chain | candidate | cycles:u | 482 | `helper_lookup_tb_ptr` | 0 | 0.00% |
> 
> Package build benchmark
> | Package | QEMU | Runs | Median wall (s) | Min–max (s) | Stddev (s) | Wall change | Wall / baseline |
> | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
> | lz4 | candidate | 3 | 79.506 | 79.000–80.063 | 0.532 | -1.25% | 0.987x |
> | zlib | candidate | 3 | 45.474 | 45.426–45.476 | 0.028 | -0.44% | 0.996x |
> | sqlite | candidate | 3 | 278.771 | 278.470–278.962 | 0.248 | -1.07% | 0.989x |
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
> v3:
> - Expand the commit message to explain the optimization rationale,
>   following feedback from Sashiko AI review.
> - Add a benchmark result.
> - No code changes.
> v2:
> The overall structure is quite the same as v1 except that v2 considers the condition that QEMU forces
> `VL_EQ_VLMAX = false` when `maxsz < 8`, which reduces the number of `goto_tb` slots from two to one in
> some cases.
> 
> For `vsetvli` with `rd != x0 && rs1 == x0`, v2 also uses a single
> `goto_tb` slot because the successor TB lookup key is fixed for a given
> source TB.
> 
> Both changes follow Chao Liu's suggestions.
> 
> v2 patch link: https://lore.kernel.org/qemu-devel/20261110-research-vsetvli-direct-chain-20261104-v2-1-8e65aadfb6aa@gmail.com/
> benchmark link: https://github.com/zhenbaii/qemu-riscv-bench
> 
> To run the benchmark from the benchmark repository, pass the baseline
> and patched QEMU commit IDs to the vsetvli-v2 recipe:
> 
>   ./reproduce.sh BASELINE_COMMIT PATCHED_COMMIT --recipe vsetvli-v2
> ---
>  target/riscv/tcg/insn_trans/trans_rvv.c.inc | 30 ++++++++++++++++++++++++-----
>  1 file changed, 25 insertions(+), 5 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..17e8eb5ecaede655b58b5bdc9f10ff9284efc5b6 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -191,7 +191,8 @@ static bool require_noover(const int8_t dst, const int8_t dst_lmul,
>      return !is_overlapped(dst, dst_size, src, src_size);
>  }
>  
> -static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2)
> +static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2,
> +                      uint32_t vtype, bool vtype_is_imm)
>  {
>      TCGv s1, dst;
>  
> @@ -215,8 +216,27 @@ static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2)
>      gen_set_gpr(s, rd, dst);
>      finalize_rvv_inst(s);
>  
> -    gen_update_pc(s, s->cur_insn_len);
> -    lookup_and_goto_ptr(s);
> +    if (!vtype_is_imm || (rd == 0 && rs1 == 0)) {
> +        gen_update_pc(s, s->cur_insn_len);
> +        lookup_and_goto_ptr(s);
> +    } else {
> +        uint32_t vsew = FIELD_EX32(vtype, VTYPE, VSEW);
> +        int8_t lmul = sextract32(FIELD_EX32(vtype, VTYPE, VLMUL), 0, 3);
> +        uint32_t vlmax = vext_get_vlmax(s->cfg_ptr->vlenb, vsew, lmul);
> +
> +        if (rs1 == 0 || (vlmax << vsew) < 8) {
> +            gen_goto_tb(s, 0, s->cur_insn_len);
> +        } else {
> +            target_ulong pc_save = s->pc_save;
> +            TCGLabel *not_vlmax = gen_new_label();
> +
> +            tcg_gen_brcondi_tl(TCG_COND_NE, dst, vlmax, not_vlmax);
> +            gen_goto_tb(s, 0, s->cur_insn_len);
> +            s->pc_save = pc_save;
> +            gen_set_label(not_vlmax);
> +            gen_goto_tb(s, 1, s->cur_insn_len);
> +        }
> +    }
>      s->base.is_jmp = DISAS_NORETURN;
>      return true;
>  }
> @@ -244,13 +264,13 @@ static bool do_vsetivli(DisasContext *s, int rd, TCGv s1, TCGv s2)
>  static bool trans_vsetvl(DisasContext *s, arg_vsetvl *a)
>  {
>      TCGv s2 = get_gpr(s, a->rs2, EXT_ZERO);
> -    return do_vsetvl(s, a->rd, a->rs1, s2);
> +    return do_vsetvl(s, a->rd, a->rs1, s2, 0, false);
>  }
>  
>  static bool trans_vsetvli(DisasContext *s, arg_vsetvli *a)
>  {
>      TCGv s2 = tcg_constant_tl(a->zimm);
> -    return do_vsetvl(s, a->rd, a->rs1, s2);
> +    return do_vsetvl(s, a->rd, a->rs1, s2, a->zimm, true);
>  }
>  
>  static bool trans_vsetivli(DisasContext *s, arg_vsetivli *a)
> 
> ---
> base-commit: a3565937b39779d4e3704298095f566e7559ad53
> change-id: 20261104-research-vsetvli-direct-chain-20261104-206bc2104ddb
> 
> Best regards,
> -- 
> WX Chen <wxchen0913@gmail.com>
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

