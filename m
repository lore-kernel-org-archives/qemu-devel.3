Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2219606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 06:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=QUKLDdI5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbXDM-00005X-LK; Thu, 10 Dec 2026 01:01:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbXDK-0008VP-Vc; Thu, 10 Dec 2026 01:01:11 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chao.liu@processmission.com>)
 id 1xbXDI-0005PI-Mt; Thu, 10 Dec 2026 01:01:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PRbzg2GUSbtL3d0sDXvqyO4Edpyv6RnH8mJEVjgSc2Xik0QkB+LEcCQE5GtWO98tVgfgMV8iOa8A15FnnrCLfklhNw6Q0pavV1zjM5ukxssf1TOgdt9QffZmi55NCH62IyCZKGY8K3gdOykp7x+kt8wCBkzEJP5MNp6Ws1zcS4loMOTh47xHdGfUToQk78o61/BQtMH8dEpgkG9zY6SIjzzfEXn/k3lJS4Gx+zlKCs6Mp23JezLwgNl2riqcM6CfLWjCN7Jt9H4WbFKma3IrT9OROTcMoGOi6AfreAilypL+kP4zwl+i2BD/Abwr3LuiRGONTG/n3CkUJkb2HAF7bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8CekHKo2NR/r3IfXWhlNaE4fRxVdCTnpjQDwK27pNn4=;
 b=aTt9A61uCTly4FY1J+icjTeV1fiahnb5GRzH9Ad/cy0W9YD7o9qaUEJ3xLS+P0Rpus4ArHe1oOSBOeiXlag+GRmUwSvVrwrCiVPWe/BQ2QjVxWMK9MQxm3ZyJTv4rEzRuT7+5rL8OuSKIczDOdlpLoPRHzElM93fDsJt17tf51spYvwFtI4R/4j40DX7FdlADxZ/CxiM3uNnTkiljUsPWYgw8852GyxKDZbZVRrBS+B/aPoDbO0qiPlqOR/3QjvNZV0fVHa+9w04PzJisw8T7KYuljK9FaMKIbBene0sbHBqDFCAFjbSk8GpLMj5uS1FaIK8+Z/GJRRbIxVoSq98hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8CekHKo2NR/r3IfXWhlNaE4fRxVdCTnpjQDwK27pNn4=;
 b=QUKLDdI5RdZNN0gjC8oHi/RFhSdyXtTqM8QKILnCzfc5e4F/J3JTe0Fo3jZZU5Gh+8MS2q7UR6EJtLaOD4QHlhDwb3PkAGSicSfbTBol9xWE0TyhuBGdAtxSakmTqRGEbpHhEK+qhbX7AE43I6RF+Ty+MScEzHNF0iUjv0t0C4Up4kttnbALuiAPse+74/JgCrXMVMSlLj13XG+TJa8fs5y7UkCnPsESi5AQHbaf44moHfn/iQ3Cs9cFBaA988dhvO1pT54Uq22t1KKLiewYgxAb+aBu+4djVbUQ04lZik/TSmBtLGHmHlbhi7+fVOWcnqNJlxs1RyZlXCAg1HdUsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com (2603:1096:405:3d0::15)
 by SEZPR02MB6255.apcprd02.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 06:00:59 +0000
Received: from TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934]) by TYNPR02MB9351.apcprd02.prod.outlook.com
 ([fe80::e5f3:5fb7:3d29:5934%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:00:59 +0000
From: Chao Liu <chao.liu@processmission.com>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH 05/12] target/riscv: remove fault_pte_addr from
 get_physical_address()
Date: Thu, 10 Dec 2026 14:00:42 +0800
Message-ID: <20261210060043.84455-1-chao.liu@processmission.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210000118.1212-6-daniel.barboza@oss.qualcomm.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0156.namprd05.prod.outlook.com
 (2603:10b6:a03:339::11) To TYNPR02MB9351.apcprd02.prod.outlook.com
 (2603:1096:405:3d0::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR02MB9351:EE_|SEZPR02MB6255:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee17968c-a5fc-4a9e-b945-ccd06e367e37
request-id: b85e4c92-2c20-4252-00c0-08df5682f69f
X-MS-Office365-Filtering-Correlation-Id: b85e4c92-2c20-4252-00c0-08df5682f69f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: 6W2SzYUp4uqY5MyPgTMPyCOuW7+X+0c5xGkXDkQKuSmm6lRU2fqFY38iVc2t9/9D5ZiSW8vhsEKAlWNSRMcun/U8tfJXnuTk9mFtw4QzCd2jaQUdDyO7MgM3BeN7VyjZWcAHLS7s1sxkR8i4DAeftzgU7nPbwvF2UCFEnuPTo3ZQp3dPWFQo4UfjDA0SnJMz/o2/ue49iNMSWgzGr8jAJwFIep/wgcfI3ejPM/ju73E4vJ3Y9DMmVreTk51jhmYIngcB7y0tsJNnnydXGa9NzVrFe1rDUQCP4RGgy4f4voRDI4gDEunhw9YbIOnMmaJ6R/E42tCRLBKeB4likQ/kmGj2dWb/EseW+KVri8TZAYt32S1p1n93kkFnqOeZyNyc78J59t1lRydu4lYUu4uIYEatF0bAm2Qq+0UDJYa+/9uUl/FO4hT53rG9TyRB3uaBsUyXxNp7HlgDEqKV2xu+4cempDFtWjVMFgfb0mUDwG1c1ub6WzQXlhn+ZGPr9eESvncE9WZTFixiQmYoHQrk6a61wlY4+fHX0vIPOFSq4WrR0BhzwKE6Z9b9UQzWiJVkbfzmrmkYF8KvKAztje0GB76/mQ8bE2axz89wR+LNnWg4jzQoX+pe16wY1hrQKPDaJLtHgZ/XiOLznRV5M5+N2Tc4BrNs4diZB17TX6qYla8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jImf5f7XH5Efn+e6u60eqJRCYDGtVMYZ/vx8sv+rKF9AYo+7YXLdk3XHHvy2?=
 =?us-ascii?Q?+Ci1funS8ZtKsYIBREbryCjNaaml9/B3NkxdezLUyAvjvWfyumwZbTbQ2j57?=
 =?us-ascii?Q?XBgCTE95jXOUcKIp7wZWBCD+koCEiVnfRshhHlaNjL1di+c+BLJIs5qDjV7f?=
 =?us-ascii?Q?59aYqDrh7WCCSmxelqlIxoQ6DMeBYzNzYBcOR/p+vKO9FEXzm8VfBRTs7TIl?=
 =?us-ascii?Q?2KeIx9VXnuckA/eXdhIgR6x9Ag7r7NGhWJEVI/E0mZsocxOe3dk/aXz7s5Tf?=
 =?us-ascii?Q?zRT9egHF92hX7W+XgwrG0RFyLxTaiy4n71dEivqqDwUPJpEijXYZo0YNBO6Z?=
 =?us-ascii?Q?7kIlyw9HPQfGEtxpu4Vwk+x9X8gb/MHglU0aPOftfXP442qVfXPSuSCpYeNz?=
 =?us-ascii?Q?UEUGLhjiL+WwhzOgVydrsvfrtDd8LByuUqj7Z5BUZAZ35IoDMERn9g+MPFsO?=
 =?us-ascii?Q?tplofGH0By+KatQmYMDjHriL6Wtrjydl9e0iwfUEP/ittN1f2dgaBadcIRaI?=
 =?us-ascii?Q?sg9PW1hWuYbYW94SB+5PdXrE7kDA0/Dkc076CG3mvE9kny71QcoK4VkD5lSl?=
 =?us-ascii?Q?AIE7jY1eX6wXsUk20Zi3sM35tJh+/NLqlJbMhdO897r6edF0LPkc8dv20Tr5?=
 =?us-ascii?Q?7afLNBCwEIhUROG2ApsL45Dlw3mQo8ES7IRdQWgcsRFp3eD3MTs8D5QgRXFK?=
 =?us-ascii?Q?sBBGWrWGdrEQUgDvRnKyFAoAdINvu7NgHZTtdVIa2X5Whp+vPScjAl99WZez?=
 =?us-ascii?Q?IsIY3tv20mYZPmrauXLS+/bFyr/BiOFbCvn8OqHYkMMyxzNlAjhKaXuRag+z?=
 =?us-ascii?Q?/7uzV9Ujz6wVGGBZW50ZT5jnLfv/7VxfexqzzlO8Ic2W+euimqNFPS9OaiiN?=
 =?us-ascii?Q?VouVJ9XSagk9RDv80R379AIBks9Be0HDTRSq2pRQlMcGwvQSdyynDE6EiapV?=
 =?us-ascii?Q?mCJTkQwLByF22Jzij4f7JiWKfKlENO1bQMt+Z8Y3eDHxO5Vxa1xPJIBHiMAc?=
 =?us-ascii?Q?4g5uOOjj8VRhqB3x3QXoiYWIBxdMi6rFyymOX37bPDRj+dvifEPEfNONt2I6?=
 =?us-ascii?Q?0nyiFcoIv7iIvXAoHlDvYBu0qWcvGm7do5hX6nj8fykH/pnYcg2Z6FnEwNhZ?=
 =?us-ascii?Q?KFA93iQA631/pgFZ463fajdceAuhcZWS/WsreHdOZ4tFhOCbXfGjdIiwwHwF?=
 =?us-ascii?Q?5Cl/38OAHzZi8XIpKc7/2iYM9dZRx8Jc2DWS3Dz/42EQKU8B8xrFjpsCVf73?=
 =?us-ascii?Q?0lxBO5AYXuMF3t63dmmtz+j853gfWp4yXqexZsNtcHQuRJpIL7WtAHfgFOO3?=
 =?us-ascii?Q?it/Elx2gD/vJpZf82RB/SDzaTqlytMLVeOVwUVRsQNSz/Z4lYB1VwKF5TkiQ?=
 =?us-ascii?Q?AbqkRvOWEN2qh1X+fs6hvtiuhc43eEhjwGh8OpcGmPgsbtvESWYe5STvoSKt?=
 =?us-ascii?Q?LwYLNwWQ0z/6EpHAGsMSNDjW+ANPT0JiDYiCabQE6s/eWHZISxZx4t1QH7Qx?=
 =?us-ascii?Q?iMm2N3C7wveK/09yCRGIgbbsC9+7mOBQHfQX4HQz0krogDqW3sSLlnG74mac?=
 =?us-ascii?Q?+5s2PPOJM5RkdHkTj2875gtJR/B2SU1nYZDOl5jufoFKiBQyUiz5h9K+4kWH?=
 =?us-ascii?Q?gWASZRW9upm7jM/NRpSylJobZdMZQZAehR+lBE7+edMjHtMbXd9AZz1FNYmD?=
 =?us-ascii?Q?4A6qkTByrWbeVVSm2cdew/fK56K75voIFnzj52DYS0+XWVYGzMpaI7JvYPJ/?=
 =?us-ascii?Q?XA9JYLx9iococVNlSj4+PqsFJnIm+Xo=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b85e4c92-2c20-4252-00c0-08df5682f69f
X-MS-Exchange-CrossTenant-AuthSource: TYNPR02MB9351.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:00:59.4977 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O/uoujwduenjAGcILKnTi1Cl+zzWcO64kCKU2W2FTnhodItOXMsLTu2+ZBOCpZt28HK/FpTFqQc7lkWM02WNXOoJXh+D9c+uEIBckIueRzs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB6255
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 21:01:11 -0300 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> wrote:

> The fault_pte_addr is a parameter used exclusively to write
> env->guest_phys_fault_addr, a field that is used to write mtval2/htval
> during guest pague faults.  There's no other use for it.
> 
> Remove it. get_physical_address() now uses env->guest_phys_fault_addr
> directly.  This simplification makes it clearer to see when and how
> guest_phys_fault_addr is set.
> 
> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>

Thanks,
Chao
> ---
>  target/riscv/tcg/cpu_helper.c | 26 +++++++++-----------------
>  1 file changed, 9 insertions(+), 17 deletions(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 33d6b41ceb..0689bb731e 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1081,9 +1081,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>   * @physical: This will be set to the calculated physical address
>   * @prot: The returned protection attributes
>   * @addr: The virtual address or guest physical address to be translated
> - * @fault_pte_addr: If not NULL, this will be set to fault pte address
> - *                  when a error occurs on pte address translation.
> - *                  This will already be shifted to match htval.
>   * @access_type: The type of MMU access
>   * @mmu_idx: Indicates current privilege level
>   * @first_stage: Are we in first stage translation?
> @@ -1093,7 +1090,6 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>   */
>  static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                  int *ret_prot, vaddr addr,
> -                                hwaddr *fault_pte_addr,
>                                  int access_type, int mmu_idx,
>                                  bool first_stage, bool two_stage,
>                                  bool is_debug, bool is_probe)
> @@ -1252,14 +1248,12 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>  
>              /* Do the second stage translation on the base PTE address. */
>              int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
> -                                                 base, NULL, MMU_DATA_LOAD,
> +                                                 base, MMU_DATA_LOAD,
>                                                   MMUIdx_U, false, true,
>                                                   is_debug, false);
>  
>              if (vbase_ret != TRANSLATE_SUCCESS) {
> -                if (fault_pte_addr) {
> -                    *fault_pte_addr = (base + idx * ptesize) >> 2;
> -                }
> +                env->guest_phys_fault_addr = (base + idx * ptesize) >> 2;
>                  return TRANSLATE_G_STAGE_FAIL;
>              }
>  
> @@ -1537,13 +1531,11 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>              int gpa_prot;
>              hwaddr gpa_paddr;
>              int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
> -                                               pte_gpa, NULL, MMU_DATA_STORE,
> +                                               pte_gpa, MMU_DATA_STORE,
>                                                 MMUIdx_U, false, true,
>                                                 is_debug, false);
>              if (gpa_ret != TRANSLATE_SUCCESS) {
> -                if (fault_pte_addr) {
> -                    *fault_pte_addr = pte_gpa >> 2;
> -                }
> +                env->guest_phys_fault_addr = pte_gpa >> 2;
>                  return TRANSLATE_G_STAGE_FAIL;
>              }
>          }
> @@ -1668,13 +1660,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
>      int prot;
>      int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
>  
> -    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
> +    if (get_physical_address(env, &phys_addr, &prot, addr, 0, mmu_idx,
>                               true, env->virt_enabled, true, false)) {
>          return false;
>      }
>  
>      if (env->virt_enabled) {
> -        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
> +        if (get_physical_address(env, &phys_addr, &prot, phys_addr,
>                                   0, MMUIdx_U, false, true, true, false)) {
>              return false;
>          }
> @@ -1793,7 +1785,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>      if (two_stage_lookup) {
>          /* Two stage lookup */
>          ret = get_physical_address(env, &pa, &prot, address,
> -                                   &env->guest_phys_fault_addr, access_type,
> +                                   access_type,
>                                     mmu_idx, true, true, false, probe);
>          /*
>           * A G-stage exception may be triggered during two state lookup.
> @@ -1814,7 +1806,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>              /* Second stage lookup */
>              im_address = pa;
>  
> -            ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
> +            ret = get_physical_address(env, &pa, &prot2, im_address,
>                                         access_type, MMUIdx_U, false, true,
>                                         false, probe);
>  
> @@ -1852,7 +1844,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>          }
>      } else {
>          /* Single stage lookup */
> -        ret = get_physical_address(env, &pa, &prot, address, NULL,
> +        ret = get_physical_address(env, &pa, &prot, address,
>                                     access_type, mmu_idx, true, false, false,
>                                     probe);
>  
> -- 
> 2.43.0
> 
> 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

