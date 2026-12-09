Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49976606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=pjNUM1XI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbDYr-0000Ti-KM; Wed, 09 Dec 2026 04:02:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbDYf-0000Ml-QJ; Wed, 09 Dec 2026 04:01:54 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbDYc-0005WG-Vw; Wed, 09 Dec 2026 04:01:53 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k9XyWhYmj/tl8KcL3DFR5bzg5T26duuu2i9hwycCz/0VRsMWLpf3/OETtoIEbLPB782DlySgGH/AGb7imQ8Y6AkVcOfT7IDdiM4uOJMCvCK8pWe0RV12AGTsWay6rISvOodQyQoTfeNKsMl8iiMEK5yd1thZOjjPZhI1KktxKyU3GdA0v+Ayxq7CT9O4SNGBWbgQ9MPhHpjfrU9SNecvWBkpL1am1l8pube9Pt7MRLLQWJIKcIMeVsYI0HVnpx37bf+bNrS3RaACesBOFwLovxNIiaQt/9SCFrP7EJyXymzMgPrV7MuE8/wq42rV7X3k/T9jasKA+81A/wFCwr/1lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ytWFibWoU6TCxe/4OPU9AHDURgjjU451l0d5xPAIiZM=;
 b=k2FPKjAxHIEiWN2tzWS+cli+J+JvZ5lPPYT9Omoa2RPw+dkzS+GvwehBz1b2vTHUJtQRnxNIGKrzqlh1TPAv2/pCjl6oAVp12NL6rsNgEHw3qCXw2h8B3h121WjzmJryzRQ4L7zw6aPjkIawpgWi+bRf7FH20J0ZkUuXobT7XZEl4lZv5bilZlDQroSHEN6dCIstf/eqH8M9xKadoxOEVaXkYBUEVitxffRxZGXzsavJquM/qquDY8XhgywWqS6dW2wRv0ZiWwdJiRgU7u7j8jE4rvFm4vJdlkW164wjRFCJoQtoKWwF2A7m2q9o5iTxXyIpv5ZKSKPRrI4iBp71Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ytWFibWoU6TCxe/4OPU9AHDURgjjU451l0d5xPAIiZM=;
 b=pjNUM1XIEcg9zV04cHHFEJfZ+Ab+hb1TkwEzJpkDkOLhFUIfzYDdBzXje/pkHc9CVa1ZvGbgqVEV1zh1RTxtIV3Jr4TqUM+sS92QaC50O9rr9jh7FG9VXXQlOTHJbIZ9HR4kSu8svytQUC9u1dYKEwAkBA7rlJ1MqMMc2MVa1lPosCTiY0jbdmfSLdrb3KhfEe3wKaZTwqA8iiOo4AO+AwLoX32M8JjSrD0ZpHvSsbYmyvrLKHayzOI753vRwLOLdwWW+J6ilxxpn3M3syNznjU9ngAtwiib+4zv9MV+bfOupaUaa1BcvmBGprD59KgATaN6gZmkm6TFlnBUoEgMxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by TY0PR02MB6714.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 09:01:41 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:01:41 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>
Subject: Re: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
Date: Wed,  9 Dec 2026 17:01:24 +0800
Message-ID: <20261209090125.93475-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH5P222CA0005.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:34b::16) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|TY0PR02MB6714:EE_
X-MS-PublicTrafficType: Email
client-request-id: ad7f7c21-3bad-4bdd-b200-d803f8e1781c
request-id: d0e23333-1885-44ae-6194-08df55d30a9d
X-MS-Office365-Filtering-Correlation-Id: d0e23333-1885-44ae-6194-08df55d30a9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003|261102124527099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: NgE66aDYFg7BhEApzO+aPH8tpy/njfFtsNzNM5+kecPMYPHLm+qoJUzxwj7skQVcxfBZKTHLOemieiXnlGYhU+dCo6cr59RN5w2FjR6RYYivXa+ag9UFKoXZTAIgIX1ebHbEllanNJxROsFW9btuycsgmLsVDF70bj8XH9ag53e43ABmHEStAmqAM4vsolOBNGOHh8QzjyHYFq2msVp6CQMsMK79jGEIRzvT2DdaixCBIp5Zg4m0qpozco8ZpwkpWomXm7jUD2TGpq7wrIVxJctNu5zbKC45xffU1gtbtKhCt5txvaVYljIZJ3398yaWd7pqTiZO4hK1FxsnCfrLZvN8AdeEdDhk25v8WT8cTxcA4Z73POB1WgDIOZclRBgRZ5A6gFojMoIgZ+ENKibGcNi3FuCXvGIXiX2urB69iUq2lZ90meVf8wDVKYGNoQEZm9sjgTqOHy8LrWlKRvUCGgDtvjXQLLewDwVOu01GzisazRDLBLXHkvEFT7cctQWGz+zINXfx6pT/YH50DnHxV98ce/Y3gmyuckk+juex8JMM6L7l0EHVIF2Y8Wc6dVqZXyGo6Tjt+J8ut+wRx93igVJVRckNDcQpf7yCILLcssRNXTIM74StNHKJtDClQ6YJnLu1cWhj6jEQt3QIV0nlR5QpUy7qe23c5p0TOaP/Yug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261102124527099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LbGgpaocJT6ju9K7U8GM4Pqo1wFSHxR4KYtW9C8A/xgbL1e0AiAebnJWK/MH?=
 =?us-ascii?Q?FhRGrvVN6u3NTT4O84FehzzIp96LqyBXhctWuCedGYYD571GSSqfK77PfSNY?=
 =?us-ascii?Q?aB3nUcq+LPRdWjfhWGbCDhllISWWCLROVGilcceDLIJGHOeJth4pO7HHhIQT?=
 =?us-ascii?Q?+aumfOlcm7l6t0dPhf0HSgECxfPZLwOsf33S3x6LESGiCBQHs5X3zRP28HhJ?=
 =?us-ascii?Q?Jb55vPCWtGOiRQH3LNOKuZyCEMF34bSFz+sdOJYCxkM/E2UYEQntEj5AQLsC?=
 =?us-ascii?Q?d/LTpZMkIaHrRQkRhpZ0ntrjo3LuG7H0ZvP/inSHOE2q20R63lAX3H8H0hSR?=
 =?us-ascii?Q?jF3P7zp5bENMCDmPxMaP3x5nozzJAOziGBzKyKt791Tyf1b0FBCoXxzR/EBQ?=
 =?us-ascii?Q?F/HV5hjmbRII/p7r4ow+hRYE3zfXIrlL09SLlkryh5uygsORcyKDQaBMXMrm?=
 =?us-ascii?Q?/Vq1npp8mcVQDiSPNzoeMDFGQOGQZQLTscttWrKtb720to81Y4K5uymwAu5C?=
 =?us-ascii?Q?jfgRPskgmT3QyujfY81PddjvpBm77dQjxwISRm7uDdDBJRdO9GKIHV3xbw0q?=
 =?us-ascii?Q?5sar6R9xs/JidAnapey66UHAp8M4r0Zhynjdyejsn6AZKjNdU0++VXrCFdSL?=
 =?us-ascii?Q?dhHpWqFpo3MpElm0JV+Di8KzfHTW9SOpuH7DA0hRQdJBeNu5uBkjA5SN5KPQ?=
 =?us-ascii?Q?43eUVGIYhMQ5F5uf/eg1h+dx1mF4Agoz97HOwSsjDXfxGuDNWCL/5FTR4aa9?=
 =?us-ascii?Q?Srptthw+6AsA/68ph0w9b8Hq14kLufoTuEppw8dPSAuejxf2a/jieFwykMBw?=
 =?us-ascii?Q?hTSI29pxqaHVu9xC9IOaO7+lxWqky/21ctLm8/3PyQcaXzFy5+bWofwZcV35?=
 =?us-ascii?Q?VnLhqOIUFSfM/S48wzCT93xL4KNdOdGIBeTpnGIlOk5LNUz5IIM8EBJPFNfR?=
 =?us-ascii?Q?ApvfyT8VMj+sIdjfXyQPeJP1P24SpMgDLmqpHs15IrQGBzemFQWXZlNZexPY?=
 =?us-ascii?Q?K3UNscxp1s8AR3a9LegSKiyXISkXcJXJlPhpnq/u0DpAs1p5qykLqj3cwu2q?=
 =?us-ascii?Q?+wSucmuEFBKxphZ4Rq0vhb6+j5K0oY7CuJy5J1svLsniwjWLtzzDH/LGKI4P?=
 =?us-ascii?Q?uTQ7XZN3u+tAAR7UW54GGL2shLBzTo8dxhQHTARw13NfVQFcHCeA8vMKft+j?=
 =?us-ascii?Q?oe1QaCc5uP+6MQaZRzKirywmrxaosyyR28EeUuBwYr0C62iaCNpkx6tSZs6N?=
 =?us-ascii?Q?+NWolf69MmmdWJVPLDejStOgvcz6dtcc9BfTC4N8xuOYOfiLXD/kr3aQ4mvG?=
 =?us-ascii?Q?hLtQnh5vIRtyKlTh/LBVvpHQz8r1U1HhaHw31iQ4ITJ3O9ZSv+OdRyAoAVDr?=
 =?us-ascii?Q?BmL1rgNlgYTqYdpsmY5FI+zn91FlZh6h+7ptjXQNns8pc7Xj6LyehZaMPBRa?=
 =?us-ascii?Q?8rgRXnafXOMsjEVFyrYO5YBuB4+VSSoB10EhZAs9GMlJifU7I+ZixTAS+exw?=
 =?us-ascii?Q?1xIsHyllVZ7gMxCQ2Sipqi93kFm70lSox+Hn00cQ5uM/iWUqjXnYGxcU23h/?=
 =?us-ascii?Q?eEeEq/o8X1JXMQ78DmYsDKtTbFn1mzlwpkGmEubmmqHUnb7TCBwYFDlsMywj?=
 =?us-ascii?Q?GeNQGOH9EmvRa+dH15WcP5xGN7+PEqt92QYbTWfrugGAO7jkr0YbS8SpjfY0?=
 =?us-ascii?Q?fqpS2sctaMI0bBkEcmKH4nEb9g4U3F4r5RplmttAxjUvquQn7u8PfBN0Iz7C?=
 =?us-ascii?Q?fS1tO5lD7xkbGlc/JBTkjzKFUKKlfi0=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0e23333-1885-44ae-6194-08df55d30a9d
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:01:41.6335 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Oe7vUsJA/TRUNPcbHbqSxiZuzypw31IcqgDcxlVR9JZe4tp8Pt1cjxnqT4EouEpx4w1S0u65gwj4paITK8mXcKEzFnVcei89oZ2zlE7M4Fs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR02MB6714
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

On Mon,  7 Dec 2026 09:34:59 -0700 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> wrote:

> Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
> testing, ship a libc targeting RVA23. Tests statically linked against
> it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
> some of the RVA23 extensions.
> 
> Use the rva23u64 cpu instead.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  tests/tcg/riscv64/meson.build | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
> index 0766f4e3ff0..68157aceec5 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>  
>  tests += {
>    'noexec.c': {},
> -  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
> +  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
>    'test-div.c': {},
>    'test-fcvtmod.c': {
>      'cflags': ['-march=rv64imafdc'],
> -    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
> +    'qemu_args': ['-cpu', 'rva23u64'],
>    },
>    'test-noc.S': {
>      'cflags': ['-nostdlib'],
> -- 
> 2.53.0
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

