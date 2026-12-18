Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF28606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=GYLnUrXB;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=S+8jddca
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg0-0000rr-A8; Fri, 18 Dec 2026 12:23:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebex-0007MI-45; Fri, 18 Dec 2026 12:22:28 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebev-0005hR-62; Fri, 18 Dec 2026 12:22:22 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvmbr1534888; Fri, 18 Dec 2026 09:22:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=As86/Rfpgaba9jqai5n1JotJJ0r2BRb+ASs90ev4G
 yk=; b=GYLnUrXBxosjXVFNyGxAEx1Z5sJS4jz2RqpkN5M7fIaPxhXg6H9sJXGGf
 tPtcnQ9FLwP4j0U9uQoQjXk6VwbqIWFK4mTm9hYL0GMKUTk3WB9/A9Oa/EfCbJft
 1xN6jLW/SBNZ9cuTsJCg0we2UBXL5ccu1raG6o0SVxBes8DsVkkgHDpqjNWT4zLt
 2AM7abojo9sTzk3q02ZQdGffRDXy8RLWboAbbkmRXKm8yWwBKlyCl7rYTzWzNR1m
 ZocGYofHnEXZPCHdJ5zhmZ6XWEQNXTufJejC8/slpWNOsCeV5IX5qAjF3WymHSZt
 At4UPJoIFIDe0xUNrchHeHI6fFd+w==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023082.outbound.protection.outlook.com
 [40.107.201.82])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmjatb1s0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oGXXFgRz5t1DZXN13z4KSfDggsuka7KY/goGDfi2ukAytTnBDjgjac2es4fTubkbDpAxaknPxNeP3K5mpPwWcUIy4CV6uYRbGLSS5CWFbIJFqCWUK+1Ef3La2W5/BuMiGycUiniHggepGK+OjTh/BCLru0/uk2Mdxv66W5TjnKKP5gLnm+mMif9rAGLPzJUuHNsa2XZaTCujW5Mzp23pl4/8mbYP93QdazneBs4zKKb4URSR00wv/Qs+xpVzBnESA2JG4cASSjVdeO7WIDABHhgI67rcN1Mg73UqvPZZpsdp8tWxBFUncnPBlYgyQz9cN/bWfckJdV+84sz4pOWs/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=As86/Rfpgaba9jqai5n1JotJJ0r2BRb+ASs90ev4Gyk=;
 b=DelNVwpQFYt5YtSEHBRrWkCjTO16IBd6/ZQQET5qR7QAxNbnwDnDzw/u3W77nv4/qCleBe/fMg5cFhll41VeZgVGF4q1gPc7BazldhfXONOfXK7i/z+srtpY8hBukgmKjbaQjNteHWfrH0QQHGlU5KXv21tRQrsp1EBCwATfmIF51Seyo7ZEl7IWbTo3qVRxyzD5afMTnAyJu1IClYwIjUkGTK9nPInxSu1oFGQ13n0590UYNsEcx3zMUgQxKlDSOmI24T1Gs1csmJkISInX7ERwdxzK8DmbRFPQ7TTThv/q7qgPbCO16HOXEH3iEyYDCfkPPfl55koIVOXZUmVb9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=As86/Rfpgaba9jqai5n1JotJJ0r2BRb+ASs90ev4Gyk=;
 b=S+8jddcaF0U7h1gzF82wBftgaJjvyZSnSmAV8+sEcDh+3uC2Ts4T8p2zI9pm/PC3REeB2jojEIoac/DlLf0oTRYCge56r9D9+oi/fo9yTecg/A2ypv++s0GexVbi592JEW3x24ciZEPZmsZdPy/Nn2+5JXsoIbb60e9fs5F0Y6tQpe5n2FwfnqJzEMZ+1+W5hlG7nkml/AmmbgnMYSawbT+DMCKDPZcp7LA5/7d/sXk/8wpCC4hieMEnzrasfvsj8iRHucKo9rjFV7AZs+FCWcodWV21mJ2N4u8GlX8aZfGLr2LK+IuyEX8AYf+VpUi207UQN0qt1Zk7LnB5v8V8zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:22:00 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:22:00 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 24/29] hw/gpio/pca9552.c: rename PCA9552_PIN_ prefix
 constants to PCA95XX_PIN_
Date: Fri, 18 Dec 2026 17:18:49 +0000
Message-ID: <20261218172024.793692-25-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0140.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:377::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 5012513b-67b8-4bf9-431c-08df5d2b6ce5
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261009223027099003|261102123227099003|261021121427099003|261021123027099003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: bzM3fK6QITgi8HXqpF81mZLVE06y7amCqtLatQG54Np03tUXDGyv3whxiDDUIwsn8+Z1N2Nbp/+WYYaxljcF+jXx/JmC38YiM40x0P5iUaLkQ2qjSAOiD5V8vbNJ18WO2BUwi/D3cklYvFGPjq70pp5XBwsHJ1cX4ZpABO0vJdhGyOzbfnO1vPvN7jy6Eb/xdLvn+Pj6O9oLnbUt6YRJoh4s0r0deRackr7PSc8XRqPK86ZMJ+H/LI3BgboPZeLe7MylJ2kp2t5YSHW/8tio78FwqYnAA1nJmdwjK8df1a5/ZTJw38p2CEjemQxEw2U76SpzKtaAQO0SAdTLpfeZxkUyjUJ8q+bnzwaMAh9ZMSgJAHuslITH/ySHrhb/LE9IeiYC24MmbW/bwofNdZbcgGbEyzZ+zXr5tPb2kPM6zfk2ZXXn2D3GyDLCFzKEVORQHrqrNf9pHjPuEN0e1HokaAvrxYvnFiXXKHeiNcrDX/FXdi5vC2xnslhNQpYqS2mcQD7V6ubTSCMc21JBQn9pnNjil8ad4vczhgREV2aveA3bYdMUalgPvU3jnxlYnsuxHWwMwd1bvCI/lTZheY/h48I3Z3x49SjVVw8RJbnzGKhkWTo0xO7ZhQ4kA/VgUdbeDAcT4JEU7bZBJfmc2yoH1SKUvzR/oXsUEk4iZh2rT7i/NeDzCPAnMHkxvL6f2kQ3rjfILRPSlmaHyVAQ+C+y+CfE8IbzaAUL5j0kOclOowASkrdDoQnXcVI2/uLXezSl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(56012099006)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?T1aoAnmroGjoWtj+CoAbI6PGDPyH0H1JrlyjA2w7RzpfyPLO6yqglH/eu7d0?=
 =?us-ascii?Q?ZmfHiBKsaGbguRAw9QOdmJCwy+8ZcRjTF3GZFgryAzictNkUK4cYLU6ESG+3?=
 =?us-ascii?Q?C0gyi587XEVd02p+yEaAi4G83Q97337gzXC/WrzMLijZYkuro9vWikTRvD1k?=
 =?us-ascii?Q?Ne/Edi0y3LVoAf17oXnciU+MOtZA6PZPJHfNgNJYy8BSFIpPoZbriAmebGdk?=
 =?us-ascii?Q?BNXjh9JtagjwYKTWw+vkHHBvdr4x5CgXcKWAG9u6khguzkyDIVJspSp4VN6J?=
 =?us-ascii?Q?En2UZU7OAZ1v/r2+WW9gPpibZZCZVh30IyDfwSXXNq3XyPQ+43Gma1czu0/w?=
 =?us-ascii?Q?QwurJJNOqpj8KWCqVe597PuMRa3F+grW4/It/5yMsmS1ZVfwmH/yEQj7Ax43?=
 =?us-ascii?Q?20lSHYqemlWb1u243rouILYpI4qyVw0I9BkpYuhSPt5cQ+s5l/O6afbiKzEa?=
 =?us-ascii?Q?tEe+F/o1LTQjBstpAw2aV2FDu/ii9gtPg4q30sE8jXqab0vLHZTY2iREloNV?=
 =?us-ascii?Q?V7vBars51oN0n6ov2oKuH26mhxOQSVp3HtEpdFxFLwoLoQYUIhEuc3IhlKBF?=
 =?us-ascii?Q?pJw9NTrTNTLuXwjGn8iisJANTyj8A3MKRndAtH5NZMMYhdPbCCDMtr0/gcRI?=
 =?us-ascii?Q?yNQmBSkKZPwHtSSwOe2s6q+dL3PahxAUinuyBRhAeHDxICmVrQVQslVUGmam?=
 =?us-ascii?Q?NREU36ntFtK9f7DEKxyN7x4E6InKRwZIR3dFFNDkNb98e/Qu+/2FEQZq7PSe?=
 =?us-ascii?Q?G1+38KM96l00iNoqZJp093E/8ywcja+XfBW6GNVNYJ6s8eY3P101K+4O4BB+?=
 =?us-ascii?Q?Q37nzi76CobE0WgXUU0On742XleIGsImgG3Jqgn5oIdIiW+Hcr5MDKFl016T?=
 =?us-ascii?Q?r9xur05n2bhdZgpWR38igTzLzMPT9Wnk35otGInDUTxiBcQ8uoYta6L1GKjf?=
 =?us-ascii?Q?OUCtuSFXPZW+y+UKCXKXNYYIzD3KxEmaHFzl12YvU31i5aordgjriATVQWYC?=
 =?us-ascii?Q?wPYuBGb/4xY+bnpnpN/XN+11RrR83g0JoUVDWdvbqCpS1aObR75kBocji5nW?=
 =?us-ascii?Q?ZKO3hj2rmxdMQ0c5rJvrFROwnxG9UIbq++enL2HSQb50WE1TwGyzh2ENaHE6?=
 =?us-ascii?Q?bxmo7hjrXchzIJqSUrnuHX2Vm3QO2TyUBrFVbK2FeHcIIjbpNOIsj84DgLWZ?=
 =?us-ascii?Q?S51FxAcgYrMLbpJDRE43FUfWbkA3BFdvwB/5P39WLXx8YJTxWGr6waXKR3O6?=
 =?us-ascii?Q?zTCDGWjkTLtA21Th4/Xct3Z0b7MwKjWjiVU9K1WYvKqjf60mj50yQy+F5ecu?=
 =?us-ascii?Q?PdLfy9POMxZVtkyUsXG2dcw5wUCQPppKZcCC4zBaacVk7GQTo8PhsMfJzzWO?=
 =?us-ascii?Q?GYnUZtuAsZJk8W7vDTYRYQqGniER3Gms46+UrYbIU8VZpBTwVCnyY0T3kIKS?=
 =?us-ascii?Q?Kky1TTwHFuOoC0VPngSITbgzAZyAIB2w2r8dN7usXAFmhuzt6iqlff5vRcJD?=
 =?us-ascii?Q?HAw3mtR+vDNHjyHEFSK97IaC81zx4I+iLVDCm9BXVUweKKVzRtvguT1knm1z?=
 =?us-ascii?Q?FRwDvn90xjifzW7CkHKkJpj7Ny1h33OfiUfx1bt0R3u7X9jHMj+mWpQCt5oj?=
 =?us-ascii?Q?K53xgBNRiOb4DsG/CwESRga4qpWbgoSb5GJItXvYivTXtSiP8gLtlKqRhaeo?=
 =?us-ascii?Q?yRvL/t/g3XQVDOUg8B57mEX+UFlJcSyKJF+u0dK6kUiTnxSct9chxtzcAsAd?=
 =?us-ascii?Q?k6UAMRwminUa/Y+U5IIuae9dmyq7vSA=3D?=
X-Exchange-RoutingPolicyChecked: Jyj2n6yrCttwXLmoJc3/sKymwbRoeTC3Xx+M5mNvDNvwR1b4GKMAzu5efSiLKxLKlCv6nw2QazlycIh8N7dMNwzDfeeAZxeQI8UmgYgEalSbByaZhfqAWwvq2LbVXDz+ZvXzJl8FWka8nVK0JIHu5g4uQCLcfc5aew/3VrYI+kuVfQ13uvl3UdsjVteK8hgyph1ewfXrYemHe5smtfanC7wsd9Ee/DERHpaN9igwiRpMd3pXBJ8HImyJx+uBh1qaMBHC94Mm7cFly96efyugLjjlde6xV0t4D6rslab9uTCH8tGFsA05Ry5GKkDkg+BzZB325It0D3GBgBGNZ9sGZQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5012513b-67b8-4bf9-431c-08df5d2b6ce5
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:22:00.2613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9GxQtroChztyxL8MdbJZbsNxcZ9kOOQUjMW5vzbCe7IHcV7jCdgwD1NkliNNjGgl0J6mvM0mJjtxOpoB1Wmlqx5yn0j6MuWznP8e3r6ZBwk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX6UtYr1dFMAT1
 iDRDDoNF6k7WkxNPEFA9Hrgwawll0lKSdCpO4VwRfugLCIU8JSrX7i3WpqkOBXkMrOZPlIlCcU4
 lDVm/N86ealm535YT8OCmzCDF4liJ1j75TJ2q3+N6P71lbb+a7G3hSHM2VVvh5Xag00yN3gCZYD
 rNYQ9B7x+67neyC/xKEAArzfLMASzMgqcXvGAJVbfS8Iq2EV7FQRjDZkYIY0hTKT90p1c0BdJQ9
 NZww7f0Jg9phDQlQbKXYphV6uhFzDCPcgBxpd0vk2JeYetIRj00apLCig7qVyNWvCtB/sO2mDKw
 vP/JqdMRWGm5NnCMtwSs4mt3L0e+RLhh2pAyZ6E58VUQcyjXjZ/zsJ6nru6L3bJ4bu/WwxRa8ZK
 J8rCLJyPVBa/sC53tY3dFLx/C8CNBPwNbWA2LFjWpeaAMw2LCWeMiqzM1f02dBhVa5qFiFoAvdW
 6hUfDmcO3GiFWRobJcA==
X-Authority-Analysis: v=2.4 cv=N8q8hG9B c=1 sm=1 tr=0 ts=6b256bb9 cx=c_pps
 a=YDC/Wd3livOBbj6CAX0Hng==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=Nr5ha7wEy1fMItnlo2gA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX43NJvbVILtWw
 Ed1l9gEgN3ljznKy+5vMFrfRmi4jNaGsHJk46I0aVeX3ZJIbRlZOFtKZ4qTjmXRcEKiv6Ni8PvD
 oqtKBYGpm42bE0AM5N+Q8puKBJIxirQ=
X-Proofpoint-GUID: U0fZKT6NuWU2px7h0LpEOOCMwY6nMQvq
X-Proofpoint-ORIG-GUID: U0fZKT6NuWU2px7h0LpEOOCMwY6nMQvq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This more accurately reflects that they can be used by other members of the
PCA95XX family.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index c84d116adf..d349b0fc72 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -69,8 +69,8 @@ struct PCA95xxClass {
 #define PCA95XX_LED_OFF  0x1
 #define PCA95XX_LED_PWM0 0x2
 #define PCA95XX_LED_PWM1 0x3
-#define PCA9552_PIN_LOW  0x0
-#define PCA9552_PIN_HIZ  0x1
+#define PCA95XX_PIN_LOW  0x0
+#define PCA95XX_PIN_HIZ  0x1
 
 static const char *led_state[] = {"on", "off", "pwm0", "pwm1"};
 static const char *pin_state[] = {"low", "high"};
@@ -172,7 +172,7 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
              * pullup sets it to a logical 1 unless
              * external device drives it low.
              */
-            if (s->ext_state[i] == PCA9552_PIN_LOW) {
+            if (s->ext_state[i] == PCA95XX_PIN_LOW) {
                 s->regs[input_reg] &= ~bit_mask;
             } else {
                 s->regs[input_reg] |=  bit_mask;
@@ -218,7 +218,7 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
          */
         if (s->regs[config_reg] & bit_mask) {
             /* Input mode - reflect external state */
-            if (s->ext_state[i] == PCA9552_PIN_LOW) {
+            if (s->ext_state[i] == PCA95XX_PIN_LOW) {
                 s->regs[input_reg] &= ~bit_mask;
             } else {
                 s->regs[input_reg] |= bit_mask;
@@ -583,7 +583,7 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
         return;
     }
 
-    pca95xx_set_ext_state(s, pin, state != PCA9552_PIN_LOW);
+    pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
 }
 
 static const VMStateDescription pca9552_vmstate = {
@@ -614,7 +614,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9552_LS2] = 0x55;
     s->regs[PCA9552_LS3] = 0x55;
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA95XX_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     k->update_pin_input(s);
 
     s->pointer = 0xFF;
@@ -635,7 +635,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9535_CONFIG0] = 0xFF;  /* All pins as inputs */
     s->regs[PCA9535_CONFIG1] = 0xFF;  /* All pins as inputs */
 
-    memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
+    memset(s->ext_state, PCA95XX_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
     k->update_pin_input(s);
 
     s->pointer = 0xFF;
-- 
2.43.0


