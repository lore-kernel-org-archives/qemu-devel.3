Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B375F606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UCIlIB+D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7hN-0001v4-AO; Thu, 17 Dec 2026 04:22:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe7hK-0001tu-Pr; Thu, 17 Dec 2026 04:22:50 -0500
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe7hI-00011z-Kk; Thu, 17 Dec 2026 04:22:50 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=huYtKY5kMLbKNAtb3DriJSc614Lut5Ga4gYf6dVzcPGvEYSzC22rbd4c5IISF8mx1XosjKzY8pRa+Yz5YGQuvrw+R8qfOYjKI44uSXu+ohECUu48aYrDd+MxHaAf7Me1ViK84QrVTMN36TazLHWsO/6HbrwgfbKrU/f0rNE+8BNKcg/qOnscRhiB9HVNp0Op41q53Jtuxy7y77e3Hr4l18fhYGfmWF+74XU8tbYBaks33zrB9uO1BGnV+rlP9jBqvV9au/jWV+7KQjeDSibslpflQPuHlHGHFgdiqhNyeKelYwaQnFCDCAPoJPvMK7CyII1JxoMX+MC93YCaoVIpvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=16PbE6Se6vvx/SyWCFGuLglDqZTBgYucNDw8/I4zIgo=;
 b=M35sJd3aO8ijblpnAQF76m3DGqjBQ212AtVN3km7hNvsbnq7FBAJjMT9BgtJU55KkbyE8TceqZOCOFwUSjgEjEAWQKf8DjE5I0IndzLAUQzoZnp9tMeuQHBSRGlPbtBvlPJ2neNzqfAUS7CG3ZJ+dAu0X1WobQtvMnui3i6dZdTslWp6C4lE+R5OsiwYPJ9IVq28d1rYJkRrWknTJ+Wly/rwHP2cdDGT5BBdIFfBvVyPCkEmNa4h/9hc6z8McSKhi5pE/1c/5xMFZu7JzDNwf0xhznBo0Oey3jMC/1hUen/wus18DZu78DCOSjsyhqepP9C+L3GWCcpnvIEY8Rir7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=16PbE6Se6vvx/SyWCFGuLglDqZTBgYucNDw8/I4zIgo=;
 b=UCIlIB+DaNhlZwJhhOS8q2/HZFn1XYFSNt4KreCyKxfqBr4stMmGCnW1Wra+DJiTaaQ1+zY1TaRW9WslghYm00Me4NnqTRrUoykFRDermkAOFhJSua2Ah7NIOT9PvM5YAxUahnHOg6o0Z5/zVyYrBFlbICM1QNMI9toiStGvt/u60vWNBtNOGG3l7SXvrOtyHBnRXbzAXz4Av/HzoqfYNVMHH1z0gTrUhwyb/zEw+AMCP7u47oZzxvFgv+07DUb6lcK51Nd6Py6dPJzDa3K/cm5G7F0JI4FUlH2PWEQ06Fg9W+LBrfQPGxX94H630u2VF+gURKDg1Bpdw1LsZ+tEDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AS1PR04MB9581.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 09:22:43 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 09:22:43 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: shentey@gmail.com
Cc: bmeng.cn@gmail.com, philmd@oss.qualcomm.com, qemu-block@nongnu.org,
 qemu-devel@nongnu.org, radu.pascale@nxp.com, simona.toaca@nxp.com
Subject: Re: [PATCH 7/9] hw/sd/sdhci: Add missing i.MX uSDHC registers
Date: Thu, 17 Dec 2026 11:23:37 +0200
Message-ID: <20261217092337.2396830-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <A2B109F5-F652-4E65-A0A7-DC0365327BC6@gmail.com>
References: <A2B109F5-F652-4E65-A0A7-DC0365327BC6@gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM6PR10CA0108.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:8c::18) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AS1PR04MB9581:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5cd845a5-1fbe-4d61-9bcb-74f53746240f
request-id: 85e26018-09a8-4ae0-86fd-08df5c1f4dce
X-MS-Office365-Filtering-Correlation-Id: 85e26018-09a8-4ae0-86fd-08df5c1f4dce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|23010399003|1800799024|366016|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022075727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: gqhn2/qzLbs4pbs8KO04rl0+RHVld3uF7TDqgZUIpRLkhuXIEjow6jEI+msTiuElUG7LZQdCyo00HNXizjnERg8JDxJkl4qS57+sg7ZCItEgG8Q6Qq1qy2CB5thAKNVpSu8k60+VIL7YCUK2UgnAe+h2UVlnhxche3M5MwnZP1Zs3iydusX1LMQpW4bNpXgHFcHSGETsDSTDLo2VdY8BRMOD9DXObKYErlzNVSWcoQYN3JbAtKd+TZuAt3AcL6e45HvI+/TtP19xPxWR0vNwbwhhx6PAPaRG2dkJeHVn3SZy/SOn2Da1HKonIXk23m6M+dwu7iR/Z8R+tAi64z2CyzLvIlurF38rcqTZs7ozOvjpEElkfTzWNcXO1UV/y7JeZiwazajuJ34/jFEaMTainkznIUUJrv5vSbOww+kA1IdilpUkabLhy3GqKlWW7dXzvMnBJls6DjuJc5VQGxKJiNOYHXOgZ/mU0ulEHd7co4rpUfURHMYbGbBNKVtb5nOBqazFI2OExQHLKY+4SULp0+s+v7OY9Fr7vMVkqrbBw6q1J1r7SRIc9Q/pH/YDmQlO0ztZ1mvMhs60GTks08ZWX7gCjZ85lMtTqNzcuIMa2n3TX57QSdXFl2smNve7O6Hx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QxjRzR1TWBth67qWM/An3m5slA5olpyoueil1TQanJfEr7BXXBhdxvK89hUc?=
 =?us-ascii?Q?cvZukR5aP6l3f3gKt6l+GfIEroY0GZgeB2b7Yb7xkLifrXUuw1wXKcuWbe0o?=
 =?us-ascii?Q?za74N98yE8DG4WjwHaafgPYswju5cIeO+usMopUWMHsgIENTkwH8JI6Sc7Y1?=
 =?us-ascii?Q?78bAzuGIbtXIwtAkfX9Ep3ksLTjC70qDbTEU5O5QWqimRmeApp+1J92zVH5X?=
 =?us-ascii?Q?L52IHH2d15XLymWsySGQ7frCp6KnsUbahGt13+0fYcKi/Xos0ZuafPDNM0cB?=
 =?us-ascii?Q?3aaVXlLNLCUkQl9RqaVcoewYnxqqIh9pNEteckBJGORR4zNRPPyUODfDkfsn?=
 =?us-ascii?Q?IVtXLp4e04nkaELwWoAbcewyV2Xwjt9qQJ6hsdZbaZHCMJ52pBEG8RDLfmAm?=
 =?us-ascii?Q?wTT5X88m3SHEgPX1xSJo1tXv1GTZ3hbOxGaqD/pQ9965eudLtSZKbhxmUvkq?=
 =?us-ascii?Q?/4ySq50CJf7KWE8kYlyVK+nZx3eiFZqk7Sa53jDDWvZBhkheBTY7u3Q2uTMz?=
 =?us-ascii?Q?4kfHTlPrgza13loN/JzSGczUFIAnLcrrQFBRJh6c+BAgf/StvuRGxFqTje1O?=
 =?us-ascii?Q?/ANaLtHyjsqpFHdUvCY/0tFrYcDXDkPJ7p0xe2hMJZj3cFO1D2FORo+J7dVM?=
 =?us-ascii?Q?fP6KGBEh6vumiSo8yR9AcSm4pyZZzPlEZ8nC7WH85UYzpdQxpb/pV7skU1O2?=
 =?us-ascii?Q?rDCv2q7rNuJX/P6Hzbxv7u7A1cOHJ5XW5pHTsbaPx7cPN//6byrdcXLczytt?=
 =?us-ascii?Q?cKVUt7J4w/NIUjG1U72EaaQZQ37DRQ0m1WDXwk9PpjqVJMDDRoGk1m/HfSiD?=
 =?us-ascii?Q?vyG7IOt5y1Vl7L6KD64lX+84p4DiwJBE4qv77qnoA6xE8MVHBLWYBcN0mXoq?=
 =?us-ascii?Q?oHFYhRnIrztAUQs6m+/6mlIv1/TCH5CLa9k8B1tLeoOJ1tnizG8j2ZLEN8jY?=
 =?us-ascii?Q?Fr/PpyoulTSeFxbO2gic12z2jqjGJKbeKu2sK7tNKbE0pqxJBBH//ohwkLis?=
 =?us-ascii?Q?/0v8yn/nYplbiRnO6b+sY0KKhQo2Rc1MPtBu7TVm3i8r5KJofSefbrqPq4T0?=
 =?us-ascii?Q?MbxbeJ+c1oeMglzM1S3X/yXE1P8RMU9p8K/RTiweQ95XH+QQgNcrXSl2shgU?=
 =?us-ascii?Q?VO8ZpwfQhleecp7ojthpOpCkQUn387lHoyUScPjxE0jahi3COh4qElA0Duc7?=
 =?us-ascii?Q?fysyJoDGlrkm59ZO07XJSPC2j4ASFpSr5YRrawq56vZzGLGlp0DH52TsOVqw?=
 =?us-ascii?Q?2BuBKK0pSYypQgwO4X+gbv6CqNu4Now81Wk0xXhHrTDVP14rtHVPHiEsn33G?=
 =?us-ascii?Q?yTde7zVlAh6XfTaZ00FuZOXtrFJOjNy3wA/aCDxV6on5R0JOqusxzbblb0yR?=
 =?us-ascii?Q?NZN4WsT5w+jfUlQ6rtVUlSDQHvTVxjs1pvcNs1abBbC9RD6USJhECnXXmQ9a?=
 =?us-ascii?Q?2TpnEBlRhrPczBKA/P5wcAa9GOWCtlFe995r2KnAUkeAxAXAEU1S5GuJFCHF?=
 =?us-ascii?Q?y2MBfCa4OuylK2yxh7Ym3FP8IUVc0WIqyC/cY0HCZjnUWTAl850JCseU3VJd?=
 =?us-ascii?Q?mvt3pnFDQFb9iNAB6yRp7baYJZc3NBpa+xRdJ21/VCNWPrKaSvVGXpahdlqI?=
 =?us-ascii?Q?wBdglCbAg0oqYwIdlSYBief8LOv70IalzUOkocrmdCPbZFYYdboJbWpmKmmj?=
 =?us-ascii?Q?Uc1FQOvoIEVqVGFUPK/opFmsy07u0FsHoIivtbQjoHbxOdXjrMHQM5ozUrwl?=
 =?us-ascii?Q?ke0ccsiq8g=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85e26018-09a8-4ae0-86fd-08df5c1f4dce
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:22:42.9922 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KF9oIaoyp3XI5etgZbFaElJDT8lTLYdikMg+F68wwWm6pcG9HWMeHZ+5QBCzm0TyQdSH0ACDQaw8UuJ4r9f+bQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9581
Received-SPF: permerror client-ip=2a01:111:f403:c201::6;
 envelope-from=radu.pascale@nxp.com;
 helo=AM0PR02CU008.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 15:27:35 +0000, Bernhard Beschow wrote:
> Looks like <https://lore.kernel.org/qemu-devel/20261104165927.678833-7-bin.meng@processmission.com/>
> fixes the same issue.

Thank you, I'll drop this patch from the next series and mention this as
a dependency.

Best regards,
Radu

