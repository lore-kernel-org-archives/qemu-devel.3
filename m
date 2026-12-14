Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68467606A32F
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:22:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDUT-0003Ce-K9; Mon, 14 Dec 2026 16:21:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <greg@lamco.io>)
 id 1xdCnd-00072G-PP; Mon, 14 Dec 2026 15:37:33 -0500
Received: from dispatch1-usg1.ppe-hosted.com ([205.220.189.236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <greg@lamco.io>)
 id 1xdCnb-0005ll-W5; Mon, 14 Dec 2026 15:37:33 -0500
Received: from m0423791.ppops.net (ip6-localhost [127.0.0.1])
 by engine.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTP id CB18320063;
 Mon, 14 Dec 2026 20:37:27 +0000 (UTC)
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11023134.outbound.protection.outlook.com
 [40.107.201.134])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mx1-usg1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id
 2490B8C0059; Mon, 14 Dec 2026 20:37:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMYzxJ+w4Ez4evNE81MUqDEamhrUKV6nfIo0PgE98KE32KyIn+dZl3q8J9OrEKAxqOS9mMX7DGnpJxubHt8tVAi+Su5bCnrTWHcKCk2M3KqRcq6TJ0H1dQvPRkhKO3VCkZELJ/oG0VBEVRbTt+gKCxfOamnBewOUcTZSy65mOaWusz2g8qI23z3Pfis2CPFShdyqCxqslAQOQgZRsPdPORJzj/cai956bRjLKo4ATZ9NGyJuBtPEL058q00lapBCiiktFnlkLkBXFONCL5Kvpzr5zhSKomsvhjuN3yO5LddrdnrA5vbhYcwF/B7puh2AexjWb4Qi6N/vn6FmYBpMhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U1bz6w6nMoQa3xcxbmLK2z9VgYJP1tYJMy5ZDlZgKgU=;
 b=lrf3WX6caLR1pZjO3/JJT8LCDzOhqDhZyrv7QSHahxpXhPgRu65bfgRYkALHa+dWO4iLM0ISUPJZpMtmo3k2sTJZ3mecoU/14rIomGKo8lAIzgqyYcsnwZQKoqAptk5Os9FrqJ6BzUW/86gvR0hDeK6Gq+7KGXnnTRt+fe2lGYVTxK+GdOl1NPRNCRLQs2qVEMQ75qW6zV0RVshYLRhIKBWTo/dNBnTFHUUmVFlMDBUlg6+3qQlZXjILKiXbWeL3ueWxmLh28xuMki07W8dF0p7nGnIYm/T3nNnauas/9lzR1ObnyMun+aZMqXqcuIAvaZaBbxGh/BBTsN4ehnpRuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lamco.io; dmarc=pass action=none header.from=lamco.io;
 dkim=pass header.d=lamco.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lamco.io;
Received: from CH0PR07MB9822.namprd07.prod.outlook.com (2603:10b6:610:190::5)
 by SACPR07MB668485.namprd07.prod.outlook.com (2603:10b6:806:542::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 20:37:24 +0000
Received: from CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0]) by CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0%5]) with mapi id 15.21.0662.007; Mon, 14 Dec 2026
 20:37:24 +0000
From: Greg Lamberson <greg@lamco.io>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com,
 hreitz@redhat.com, stefanha@redhat.com, fam@euphon.net,
 Eric Blake <eblake@redhat.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH 0/3] block: fix FUA flush ordering with write_gen
In-Reply-To: <20261205092514.404-1-akshatrawat095@gmail.com>
References: <20261205092514.404-1-akshatrawat095@gmail.com>
Date: Mon, 14 Dec 2026 14:37:19 -0600
Message-ID: <179728064000.3459449.16853303211639046238@lamco.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DM6PR07CA0116.namprd07.prod.outlook.com
 (2603:10b6:5:330::13) To CH0PR07MB9822.namprd07.prod.outlook.com
 (2603:10b6:610:190::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR07MB9822:EE_|SACPR07MB668485:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cc4909c-49ff-41c1-c19e-08df5a220f35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10070799003|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|56012099006;
X-Microsoft-Antispam-Message-Info: ZHFPdaC7cbE4G5Puqg3vTvwoRe+TJWgVX+FdUkeg9af+fD+ce3YO4bPlXiyhmaeI9h4syt13FM42HHd3OCYkH1AAVzsNoD4kUunuU4VChqn6Q2kN3d3xogdtauOJUm6dFXwPDPwvd7ZQBqjpNgpFVt4CJ0kGqAgGiAAAZ5ZBubl+nEzXvYWq6O5DIah08Ic3QAF9ZEic1qa576DY/yrgo8D3oa5XBBEOiamMfazJP+eWLMyYvqdS5Iiz7g4TntfwNqw7oUKTjC6kNUB1e6L5Gw8DZQ9GbogtWHet00PfLwbdjxXlVqZ8m9e/5AD1jrVAq/mVFaDCQor+C0YkMwQvjW+V9RqvsBBTJpB6wzyKaXDk1dByBZG1zRAqcqeqPnn7a+vajfAUSiMGLGLpXNauf/OxDYIEx+31da9DLeOhp3BrO+dDDJWtVO4T/4A7SHfk0LSpz3pKZ7FrXhJuvWDVfEX6RMQbna8FwkshEpK66GC8DkruskXW6+yjf4o/6TJcbaeI4icebs73Z9sksfeaQWUCEer1OC5pwKvUaQJ6hrY06ay0wkOOubTl9jsXGYb1gjEswbGZpKULQeR04milApXAbVBBkJQrV378EmTT6xv77Od1/OOihiMbu966lJMkgr9IlflV+dYy8mlHhNQObjNMnkHvpinL64qqGzW05T0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR07MB9822.namprd07.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nKzZ1Lq/JB4weJmnlL6AnHMBf1TXVAZhkV3gMBKD/mgOggQ/e34sRMyDsb8B?=
 =?us-ascii?Q?ZecjEGA7AImXlXOkfPOEh0ZPrFUxOIuVDThbqHbgvFp+IyxoHvzFWfDrf3tI?=
 =?us-ascii?Q?94jq+ZcbnPFmEbG8aGrDh3nS7NkwUp4uOPyzeus2EGOVYFbsR8MaLBdagiJE?=
 =?us-ascii?Q?4MJK7X1LqODrE9cRDx6w/TroCC1ncwQ4/jsNKUK5mnYiXU/aKPZSqaMKzb8J?=
 =?us-ascii?Q?59DM7ASkO3WoDW6PHDBgPeaFRsU9l7L+08J+08e5U3tWs5/qwE+yABHsx75j?=
 =?us-ascii?Q?zlBOT3L7I1zDVXMdySSIL3T+F4f/Q6RQjAoX7IcMnOqqM5uay5eLx8iY8fhM?=
 =?us-ascii?Q?+fgFBcUDEiYGEsnq9R+zE4JQYrBGbXzmZb/qss/1eYRdfvCd8fL0ehUizTiO?=
 =?us-ascii?Q?Iq5uDy/LZrkV4GfQy3Y2zt/PgN1gM/+c4NHx3BS7eYRj3g8mAQV5UpQMj+7U?=
 =?us-ascii?Q?LKQ1tQztR0qYHf2uUfinQI3Uib4ytJYvdumBhTOg6rRk9m8+//IB9HJYsFXf?=
 =?us-ascii?Q?cW7/6j2ZP6hc/OQCNBNfqtXLrx4cZAZF8BOU3b3N+R4DlwC4rr0np+Mbf/Z2?=
 =?us-ascii?Q?BnXWetUjyMajU4UM8q+71fx0gPTusCnuRAAJyFVf6OAQ0/0it3ACTAi69K/j?=
 =?us-ascii?Q?7FnqeYSUwVFa7iBPu8DJqv4BGA/aL+ipYJAANeJcDs8iqAEvQETUobdq2BZ7?=
 =?us-ascii?Q?Sec0tSC2z4wpn/w54tsF7VfcCrmJGNwsl+ztoj+kKIh8We2+mlbJjvB7r6x7?=
 =?us-ascii?Q?IOPkhRgsenCRpShB+B+3VEmg9If2sUmF43N79cWkxnuqSX5FT8zIEX9x4KAF?=
 =?us-ascii?Q?iVwG5FXW26ogcTugB74jguneiTVHhoM/JasjKWqPUVuTRa039L+MHGXG4gi4?=
 =?us-ascii?Q?Z2xPYLZK8swaYYOwLuG1ZEudVuh2O9GLuE/nZBL0z0rqsEeKSSXR1mai+TLe?=
 =?us-ascii?Q?SOysKRw57qmgPEtThUVkuFGL2t1Vhr/qhMIR9Ul+XVW4AIOtmxT+nnDmvPQJ?=
 =?us-ascii?Q?IPVakkhU6XbW8zdXPCZO3B11MmEEKYCaQCmt24UD9HW0yXEoIUidCAtd7Scw?=
 =?us-ascii?Q?0ecVLJBAAR7UBVSt3Wdk0q6+l+R+0XQPvaJ5mqZWbthHBi539v3LeK7PUAhU?=
 =?us-ascii?Q?QJv608AcRpvRQW1IIeSZvBIynzXcEEKO+gK09SFZrV+ZEg71DAYaxjOum7g4?=
 =?us-ascii?Q?spUE4oBj5mePmzR1KBw6T+YV5GzY6rvlYwCcOYuq14itz4ePdYKv3UfkpcTA?=
 =?us-ascii?Q?6H+HrepFhKqHY+ADwKeTu0MrIn2LjBycklDPmk6dAjhfsMUxSDujEBI8Y7v5?=
 =?us-ascii?Q?1PCQwA0Mf2ylBEYjzne4ok9EcU6FZ3dvgqjCZYOkMu0hGFq64QKdgJjRR1Ak?=
 =?us-ascii?Q?kGs3DZseqMZm3are/3m25kah++fsCgX7fZxcnDrMez7SSQH7UJ2vfwhRpYcu?=
 =?us-ascii?Q?8LAO6lTMc/b9dOUfZ6SGxq+od7XE27z/6B7tq46Mbv9rcbTcUiHeoi6cs4cM?=
 =?us-ascii?Q?I43eD3k8K7fWTSqorpeX0qcURRt0uWTwMdpQNID9XILd8494ErONmzEFr7cf?=
 =?us-ascii?Q?SygL4/bgI2ZWVTalSlimGqFT2RIr1CmpnbUssySnq4gIELuMcF+sgThC2JyM?=
 =?us-ascii?Q?qnpyho5iTr/ZFWghNdokdeEAeQ01f09UWThfl4Pe5j+fqschyj2UnwE5o4H/?=
 =?us-ascii?Q?6nCC9KnLLytn3wPtERw41CUr4nJ1YVdNzhM/V53GFC8iBgXMqnzueybVg3KY?=
 =?us-ascii?Q?ozrViqhbaA=3D=3D?=
X-Exchange-RoutingPolicyChecked: URDX8Vd2KU/oXvqgB7ievNziUNzMPIpnO7X65C6EJJQL76xI2ZiZbm0aZG64nEfVtFDjrJtwTS1BgmoNTZGG2sUvQpKQWbXhiFpuKEL8DVG6nR9UCj2t2SOcTz4/hPIVDn/GKCTHuxhGNwA3f1CxIMJWNLOqKyVCZnyjRET0Fklj01/iHC4S2BCzOrTLbACdlaOwgzUDqKbYgrDFrXzAQ2pPIxRCewliwoCg8756loRVuVWUSyxQWQ+KhScI1t9G/PhCOzoirDZJ3gjJrHsIMjZnn2J32+KSmg3BTGAl4xV6rhf5A02+f8eyZfiqZMfVSdAkYHgkj/+MLgseZAEuRQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: S/JCNBMi7DsfHWAMubXvRqiCzNTDOrj5pGzTlaurDGFvrAP5CXFTSGe9jcrbgZ1dNr647c0d5psG4ogbeURrnYFWiGHSskZZSjwyZPL34go1eFK/iA77sW8lI7OCPNksnQVBIjzGcSWeKomGqZp+huJFmYkgeIysrmOzjr7pubrFosVuYGSXI1DsHnoO0nhjawt0VXl1tMxZDqBGRoKPFZBfTk+HXLeHbwbCoVVvyHxMNvF3U0s8p/vV3405ukdOV2XM61dgbtYc1WcaAWr43WqCAJfJIE9tpGDGe09aKOHT7R2tYUEEHDOprxn43QjqEy6amtdi2d3FOfWoojGePTezjw+TcmiD5iam+SBW9Va/OUvhKsYlE36UQf2O+1zDQt8N6sH/teMqvfcEnSNTTuSq0X0mCfhWtQWpmxed5hPjYAAyWGwWd0mpJ/w9ynTwwU1EiS7+szfAj2P7J2FNGzoqpbWXsvjo3vJSS0eRS3qqZJBxSAB7t96x9WqrlbkQK/FsLnAKsG5eaOwPw/lJjZ8q3Cnvv8UBTImLDdF6+DRwSc0xTCIVU3gUc2bQvegi9XOhDy1U5c9lZ3HXZy6S2RLYg+EON7LzO5KhzVvTXu0=
X-OriginatorOrg: lamco.io
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cc4909c-49ff-41c1-c19e-08df5a220f35
X-MS-Exchange-CrossTenant-AuthSource: CH0PR07MB9822.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:37:24.1968 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 41970caf-9d15-4ba7-bce3-02b104df56b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DunL1xMb/YD68Qh6gTFUSzcRYQDjSMgw3VmsoLYhilxVmoFGl3TmxxIpQ8D7MtEV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR07MB668485
X-MDID: 1797280647-BRmGYKA8_AAJ
X-PPE-STACK: {"stack":"usg1"}
X-MDID-O: usg1; us-east-1d; 1797280647; BRmGYKA8_AAJ; <greg@lamco.io>;
 2e5fc9bf6028ea0c60843253fb0b8355
X-PPE-TRUSTED: V=1;DIR=OUT;
Received-SPF: pass client-ip=205.220.189.236; envelope-from=greg@lamco.io;
 helo=dispatch1-usg1.ppe-hosted.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 14 Dec 2026 16:21:45 -0500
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 09:25:11AM +0000, Akshat Rawat wrote:
> This series fixes an ordering issue where emulated BDRV_REQ_FUA flushes
> can be skipped by bdrv_co_flush() when bs->flushed_gen already matches
> bs->write_gen, including file-posix under aio=threads (GitLab #5056).

Resending: My copy of December 7 isn't in the list archives.

I ran the reproducer from #5056 against master at 1774f2209b, with and
without this series. In 200 rounds a guest on ext4 syncs, makes one
RWF_DSYNC write, which ext4 sends as a FUA write, and then one plain
write, on a disk the host records with dm-log-writes. The host's log
shows whether a flush reached the device between the FUA write and the
next write. The disk was host_device with aio=threads, once with
cache.direct=on and once through the host page cache.

Without the series, 133 to 142 of the 200 FUA writes weren't durable
when the next write arrived, over two runs of each setting. With it,
every FUA write was flushed before the next write, in all four runs. I
didn't build with libaio, so aio=native isn't covered here.

Tested-by: Greg Lamberson <greg@lamco.io>

