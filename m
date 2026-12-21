Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06954606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFuGnNww;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X1vYEg5y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfea1-0003Qv-Uk; Mon, 21 Dec 2026 09:41:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfeZw-0003OZ-8t
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:33 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfeZm-0000VR-R1
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:30 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLEdVxs3717671
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:41:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fdjj7MNjm2Squ8F8mBk9Da8R/30sFKUb/degotRWt7E=; b=cFuGnNwwS4AHMngS
 FEZK3mJB8iIziPKdlngvz+CkpQzCKlCUCTiyvugr9eETizIecplS+NjMUiDa4ZSf
 8tBeEFRi3kg3i8S3OeKbwfrbJ1h11GSGe8sEIEXHu/fjskZp4EdIpyRyo2xHQ2Vz
 tSQ1LaPIj0SeDvkYxVQhYgiTlz1Mwl/F3cAt0JQTnhUSbqwJNSN3vVUoSoS+DTTd
 F4rpsEvC5wa+quDVdfu6x1BXK52fdk9AbABt6Wg7C/N8WjTzFcugAMTuWvJQwv2O
 f5+x8Hu8sZc7ep9AHrO5U2uBCI27Mu1FqVU3PzqE5kEANkDSdywzVWCNvSiDYjTw
 nZmN4w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62pr068-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:41:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-95370f75f10so238591685a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797864080; x=1798468880; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fdjj7MNjm2Squ8F8mBk9Da8R/30sFKUb/degotRWt7E=;
 b=X1vYEg5yiHTZ6DjtJw2Pjh0n481aUuDj1J5ki6puAjyKzGyDuD4shU58M2HEX92y/Y
 ubtUkQs2PBRRecoQEsJ/qJ80J36Nz2M+lnvtxLcExb9imdLVdbCGwwYfnqoyetrtvTYQ
 lp+dXh7Uiu3vC0B5QBLiZNB5FfBVawWT6YOIXB44K7/fDPeGN4IQXYLB0qD97UywpCLB
 hl3ffbgDU1/czolCdmnY3mHNlQ7dN/Hgn/QsjC5r4Qw0h/yNUCYlcwKUqhrEmxenNMBx
 oVUBwVXu0oN77P7/Hzbzy3Fwf3MyN13Lsc5M+ei+NI95txmlykov2JGDM/BveULy3MXn
 N5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864080; x=1798468880;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fdjj7MNjm2Squ8F8mBk9Da8R/30sFKUb/degotRWt7E=;
 b=kCO0ejRfN+lCRGxFug8zkit8fwAbclq78Ya/mx9HJg319mTulJism0mZO6/VsrlL7L
 1374mKMuBLKT/WWQdu/D1oev5XpY0IeAr4HrxGnkVbUsamMx8RaVdPtDscLT9ZXjQWxo
 O34F7LqQfm3kIVDJ+SVhutlzXn+8d9DrAc7SbwJIK3rh8mQ/s2hR/1OMX/IuXbeAk+Ja
 L4qN/9YoKy6tLl1fpqrOi5+4Be0xLkgFLmtQOOUwzwx3RebPBOFXb9Ss7jtgHATsFp0P
 Sh9lNaBrHpir9lJBRvz02yi3I1U0TKurrNFIzYhIXgNRr3M9OJDeZsbqqavoaX4AYS/a
 Avpw==
X-Forwarded-Encrypted: i=1;
 AL+hErHkFDlaOH7tak2dT55kq852hwJTaqVopQ0IqNTlhqN1tnz49HoC2bUPP6J6mqT9ov2eOhCWMEaCk6Fj@nongnu.org
X-Gm-Message-State: AB4q+uH223+XekG1lFjGfNlX/3TfPEUzO0JQva8NdrP8URJwupaD2WCT
 vcO40pME2ggIVBv3cbwLDOtjcLjGcNKlHo1FQx5GFzIARvM3+8XbwjsgfGwZG/D5MmJeuvcojGm
 aE5P4cSOkbkwK+XqTcM2RUs3+PgeNpkV/izmvBb8MVu3ayuHqUY7xtzbz9/c1uaGnBA==
X-Gm-Gg: AZFdTZcRa4WIDMWGzJqPzAb/FFK27fvzOPIWVLT83bPYj6ggK/tLJMBEV8ig6F7+0Nn
 SpqswIfBmyK+72RCt6PJtbFpLYQ0RKrZDUDvezCWNHYLskGjiUC2X/MgcdXMIlXHBN4GYZQHrF1
 JoiDchDbjgBDj/fcC/b+RWIiFBedFlsOZWw1Ih4KSvPgSSia6MMJm5X36ZFAblYUQFpwT1XAbg8
 EmzdtS6iGCEgTn8Hs/olf4cAzeVp0IIYMDtZtS8A4OM27gocPAuhmRNzTNabY51vY6cTz1pwqpi
 e1DlHN5HkWvRbt3iwYAZbgMnfy1hqYveXg6IGONJn0Eb+7TWWtpIDThupsCZdJXbe8ruQ5Ng7eG
 Z2ucGd5kof+jHNYi94dhT+yYUoSAasg02MbTq0yhRwI5y7c0GNxYD8afbKuuaZKP3KPQaIiqRM6
 1OyEpBEIE4tevuyFuoXg==
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id
 af79cd13be357-951dc72b461mr1373191785a.13.1797864080262; 
 Mon, 21 Dec 2026 06:41:20 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id
 af79cd13be357-951dc72b461mr1373184885a.13.1797864079645; 
 Mon, 21 Dec 2026 06:41:19 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95426a5efc9sm230396985a.11.2026.12.21.06.41.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:41:19 -0800 (PST)
Message-ID: <b39a7f2b-3760-48dc-a2b9-1f3dd6f69b0c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:41:16 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] target/riscv: Fix icount trigger exception PC
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
 qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
 <20261218152150.3912737-3-himanshu.chauhan@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218152150.3912737-3-himanshu.chauhan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iyYvIj8kaonBAxCfhPiaadMAzQWvxBYg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXzCpsOsWaQETa
 BccRmAa7cqIACOzX0qdGULRXi81ioceUta9+xMLVCyoAixLnP9F99qMtDgd8/7lz7GjOKftwCY4
 xrLDJZ4+BEsjtfoEIf1JaSt55m8JWdc=
X-Proofpoint-ORIG-GUID: iyYvIj8kaonBAxCfhPiaadMAzQWvxBYg
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b293a91 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Xt3aY7vK3ztYvYV0jf0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX+/cQ7ycOWOO/
 aISZzQ8x/+24vAPebM0OAXImOZttFZd7UV/tol+IEsv2ArwoXihFT0vOhI1kB7Z+kA25VgL0gzJ
 ysr+xMuMk/J8rffJVaPww8Skm2b3Hrsan/RGfNBN7cLhoW7hhkhEKIKgxI3J4Vzave65DryEYQ9
 u9ikZcJCZP/24Pz6fQrX4rChVSaJGzqGdlWgXfeCYpc4jYsV5YTZOo/rjW+cnHhn/eXwq5xasq/
 RXyk0zs2FBiQ9EcrZX5MemL4dKhN4xyvrUog4LMcoyXNSFgeGKcS1xk7Xqs2Cw6/irWdYRRDL2j
 jAFKpre81R72tnKSMQMixEOu84B4yL/MXIdDDTzEnwJy9d2eGkp941UTjWd5wXR8AwBPXUbQRMF
 iFLKqmntopwBuxurRHjYkI0FOAwZ9hQqR+pqM9CNg814UVcLlNyN4NEfHRH9VMsdbOcuC4Un/Ml
 NZpoqe5IYcZ2ttSwQRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 12:21 PM, Himanshu Chauhan wrote:
> Per the Sdtrig specification, on a breakpoint exception with icount, xepc
> must contain the virtual address of the next instruction to execute so
> program flow is preserved. A one-instruction trigger must therefore fire
> only after the counted instruction retires, and xepc must contain the
> architectural successor PC: the branch target for a taken branch, or the
> fallthrough PC otherwise.
> 
> QEMU previously disabled the translated-block trigger flag when icount was
> enabled and relied on timer and privilege-change callbacks to update the
> count. That allowed the trigger to fire outside instruction retirement
> before the guest PC advanced, causing Linux to observe the old PC and
> re-enter the same breakpoint while single-stepping with icount.
> 
> Fix this by publishing the icount trigger flag in translated blocks even
> with icount enabled. The translated helper now decrements the trigger count
> after the instruction has committed its successor PC and raises the trigger
> action only then. Privilege-mode changes, context CSR writes and migration
> post-load refresh the cached enabled state because icount trigger matching
> depends on the current mode and context.
> 
> Remove the old itrigger timers because instruction counting is now tied
> to translated instruction retirement instead of virtual-time callbacks.
> 
> Fixes: 5a4ae64cac49 ("target/riscv: Add itrigger support when icount is enabled")
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu.h            |   5 +-
>   target/riscv/machine.c        |   7 +-
>   target/riscv/tcg/cpu_helper.c |  10 +--
>   target/riscv/tcg/csr.c        |   3 +
>   target/riscv/tcg/debug.c      | 121 +++++-----------------------------
>   target/riscv/tcg/tcg-cpu.c    |   7 +-
>   6 files changed, 35 insertions(+), 118 deletions(-)
> 
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index 49a1186bdb..3109d71470 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -484,8 +484,7 @@ struct CPUArchState {
>       uint8_t trigger_cur;
>       /*
>        * num_triggers is the length of tdata1, tdata2, tdata3,
> -     * cpu_breakpoint, cpu_watchpoint and itrigger_timer
> -     * arrays.
> +     * cpu_breakpoint and cpu_watchpoint arrays.
>        */
>       uint32_t num_triggers;
>       uint64_t *tdata1;
> @@ -493,8 +492,6 @@ struct CPUArchState {
>       uint64_t *tdata3;
>       struct CPUBreakpoint **cpu_breakpoint;
>       struct CPUWatchpoint **cpu_watchpoint;
> -    QEMUTimer **itrigger_timer;
> -    int64_t last_icount;
>       bool itrigger_enabled;
>   
>       /* machine specific rdtime callback */
> diff --git a/target/riscv/machine.c b/target/riscv/machine.c
> index 0de06e9588..2ab02e09c5 100644
> --- a/target/riscv/machine.c
> +++ b/target/riscv/machine.c
> @@ -22,7 +22,6 @@
>   #include "system/kvm.h"
>   #include "system/tcg.h"
>   #include "migration/cpu.h"
> -#include "exec/icount.h"
>   #include "target/riscv/tcg/debug.h"
>   #ifdef CONFIG_KVM
>   #include "kvm/kvm_riscv.h"
> @@ -336,12 +335,12 @@ static bool sdext_needed(void *opaque)
>   
>   static int debug_post_load(void *opaque, int version_id)
>   {
> +#ifdef CONFIG_TCG
>       RISCVCPU *cpu = opaque;
>       CPURISCVState *env = &cpu->env;
>   
> -    if (icount_enabled()) {
> -        env->itrigger_enabled = riscv_itrigger_enabled(env);
> -    }
> +    env->itrigger_enabled = riscv_itrigger_enabled(env);
> +#endif
>   
>       return 0;
>   }
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 58e98e975c..0375b930be 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -940,10 +940,6 @@ void riscv_cpu_set_mode(CPURISCVState *env, privilege_mode_t newpriv,
>       g_assert(newpriv <= PRV_M && newpriv != PRV_RESERVED);
>   
>       if (newpriv != env->priv || env->virt_enabled != virt_en) {
> -        if (icount_enabled()) {
> -            riscv_itrigger_update_priv(env);
> -        }
> -
>           riscv_pmu_update_fixed_ctrs(env, newpriv, virt_en);
>       }
>   
> @@ -982,6 +978,12 @@ void riscv_cpu_set_mode(CPURISCVState *env, privilege_mode_t newpriv,
>               riscv_cpu_interrupt(env);
>           }
>       }
> +
> +    /*
> +     * Icount triggers are scoped by U/S/M and VU/VS mode bits.  Refresh the
> +     * cached translated-block flag after privilege or virtualization changes.
> +     */
> +    riscv_itrigger_update_priv(env);
>   }
>   
>   /*
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..7c05c866fd 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5732,6 +5732,9 @@ static RISCVException write_mcontext(CPURISCVState *env, int csrno,
>       }
>   
>       env->mcontext = val & mask;
> +#if !defined(CONFIG_USER_ONLY)
> +    env->itrigger_enabled = riscv_itrigger_enabled(env);
> +#endif
>       return RISCV_EXCP_NONE;
>   }
>   
> diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
> index 07e69bc49b..a3f2cdcc9c 100644
> --- a/target/riscv/tcg/debug.c
> +++ b/target/riscv/tcg/debug.c
> @@ -32,8 +32,6 @@
>   #include "trace.h"
>   #include "exec/helper-proto.h"
>   #include "exec/watchpoint.h"
> -#include "system/cpu-timers.h"
> -#include "exec/icount.h"
>   #include "accel/tcg/cpu-loop.h"
>   
>   /*
> @@ -768,21 +766,6 @@ itrigger_set_pending(CPURISCVState *env, int index, int val)
>                                      ITRIGGER_PENDING, val);
>   }
>   
> -static bool check_itrigger_priv(CPURISCVState *env, int index)
> -{
> -    target_ulong tdata1 = env->tdata1[index];
> -    if (env->virt_enabled) {
> -        /* check VU/VS bit against current privilege level */
> -        return (get_field(tdata1, ITRIGGER_VS) == env->priv) ||
> -               (get_field(tdata1, ITRIGGER_VU) == env->priv);
> -    } else {
> -        /* check U/S/M bit against current privilege level */
> -        return (get_field(tdata1, ITRIGGER_M) == env->priv) ||
> -               (get_field(tdata1, ITRIGGER_S) == env->priv) ||
> -               (get_field(tdata1, ITRIGGER_U) == env->priv);
> -    }
> -}
> -
>   bool riscv_itrigger_enabled(CPURISCVState *env)
>   {
>       int count;
> @@ -790,7 +773,7 @@ bool riscv_itrigger_enabled(CPURISCVState *env)
>           if (get_trigger_type(env, i) != TRIGGER_TYPE_INST_CNT) {
>               continue;
>           }
> -        if (check_itrigger_priv(env, i)) {
> +        if (!trigger_common_match(env, TRIGGER_TYPE_INST_CNT, i)) {
>               continue;
>           }
>           count = itrigger_get_count(env, i);
> @@ -817,7 +800,12 @@ void HELPER(itrigger_match)(CPURISCVState *env)
>           if (!count) {
>               continue;
>           }
> -        itrigger_set_count(env, i, count--);
> +        /*
> +         * This helper is emitted at TB exit after one guest instruction and
> +         * after the translator has committed env->pc to the successor PC.
> +         */
> +        count--;
> +        itrigger_set_count(env, i, count);
>           if (!count) {
>               /*
>                * From the 1.0 spec: "When pending is set, the trigger
> @@ -832,6 +820,9 @@ void HELPER(itrigger_match)(CPURISCVState *env)
>                *
>                * Note that itrigger_set_pending() is a no-op if we're
>                * running debug 0.13.
> +             *
> +             * Software writes still validate pending as a read-only field;
> +             * QEMU only toggles it internally around the trigger action.
>                */
>               itrigger_set_pending(env, i, 1);
>   
> @@ -844,53 +835,13 @@ void HELPER(itrigger_match)(CPURISCVState *env)
>   
>   static void riscv_itrigger_update_count(CPURISCVState *env)
>   {
> -    int count, executed;
>       /*
> -     * Record last icount, so that we can evaluate the executed instructions
> -     * since last privilege mode change or timer expire.
> +     * Icount triggers are matched from translated code after an instruction
> +     * has committed its successor PC.  Timer and privilege-change callbacks
> +     * therefore must not decrement count or fire the action here; they only
> +     * refresh the cached TB flag state.
>        */
> -    int64_t last_icount = env->last_icount, current_icount;
> -    current_icount = env->last_icount = icount_get_raw();
> -
> -    for (int i = 0; i < env->num_triggers; i++) {
> -        if (get_trigger_type(env, i) != TRIGGER_TYPE_INST_CNT) {
> -            continue;
> -        }
> -        count = itrigger_get_count(env, i);
> -        if (!count) {
> -            continue;
> -        }
> -        /*
> -         * Only when privilege is changed or itrigger timer expires,
> -         * the count field in itrigger tdata1 register is updated.
> -         * And the count field in itrigger only contains remaining value.
> -         */
> -        if (check_itrigger_priv(env, i)) {
> -            /*
> -             * If itrigger enabled in this privilege mode, the number of
> -             * executed instructions since last privilege change
> -             * should be reduced from current itrigger count.
> -             */
> -            executed = current_icount - last_icount;
> -            itrigger_set_count(env, i, count - executed);
> -            if (count == executed) {
> -                do_trigger_action(env, i);
> -            }
> -        } else {
> -            /*
> -             * If itrigger is not enabled in this privilege mode,
> -             * the number of executed instructions will be discard and
> -             * the count field in itrigger will not change.
> -             */
> -            timer_mod(env->itrigger_timer[i],
> -                      current_icount + count);
> -        }
> -    }
> -}
> -
> -static void riscv_itrigger_timer_cb(void *opaque)
> -{
> -    riscv_itrigger_update_count((CPURISCVState *)opaque);
> +    env->itrigger_enabled = riscv_itrigger_enabled(env);
>   }
>   
>   void riscv_itrigger_update_priv(CPURISCVState *env)
> @@ -925,18 +876,10 @@ static void itrigger_reg_write(CPURISCVState *env, target_ulong index,
>   
>       switch (tdata_index) {
>       case TDATA1:
> -        /* set timer for icount */
>           new_val = itrigger_validate(env, val);
>           if (new_val != env->tdata1[index]) {
>               env->tdata1[index] = new_val;
> -            if (icount_enabled()) {
> -                env->last_icount = icount_get_raw();
> -                /* set the count to timer */
> -                timer_mod(env->itrigger_timer[index],
> -                          env->last_icount + itrigger_get_count(env, index));
> -            } else {
> -                env->itrigger_enabled = riscv_itrigger_enabled(env);
> -            }
> +            env->itrigger_enabled = riscv_itrigger_enabled(env);
>           }
>           break;
>       case TDATA2:
> @@ -945,33 +888,17 @@ static void itrigger_reg_write(CPURISCVState *env, target_ulong index,
>           break;
>       case TDATA3:
>           env->tdata3[index] = textra_validate(env, val);
> +        env->itrigger_enabled = riscv_itrigger_enabled(env);
>           break;
>       default:
>           g_assert_not_reached();
>       }
>   }
>   
> -static int itrigger_get_adjust_count(CPURISCVState *env)
> -{
> -    int count = itrigger_get_count(env, env->trigger_cur), executed;
> -    if ((count != 0) && check_itrigger_priv(env, env->trigger_cur)) {
> -        executed = icount_get_raw() - env->last_icount;
> -        count += executed;
> -    }
> -    return count;
> -}
> -
>   target_ulong tdata_csr_read(CPURISCVState *env, int tdata_index)
>   {
> -    int trigger_type;
>       switch (tdata_index) {
>       case TDATA1:
> -        trigger_type = extract_trigger_type(env,
> -                                            env->tdata1[env->trigger_cur]);
> -        if ((trigger_type == TRIGGER_TYPE_INST_CNT) && icount_enabled()) {
> -            return deposit64(env->tdata1[env->trigger_cur], 10, 14,
> -                             itrigger_get_adjust_count(env));
> -        }
>           return env->tdata1[env->trigger_cur];
>       case TDATA2:
>           return env->tdata2[env->trigger_cur];
> @@ -1163,8 +1090,6 @@ bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
>   
>   void riscv_trigger_realize(CPURISCVState *env)
>   {
> -    int i;
> -
>       if (env->num_triggers > RV_MAX_TRIGGERS) {
>           error_report(
>                   "Invalid configuration: 'num-triggers' must be less than %u",
> @@ -1177,12 +1102,6 @@ void riscv_trigger_realize(CPURISCVState *env)
>       env->tdata3 = g_new0(uint64_t, env->num_triggers);
>       env->cpu_breakpoint = g_new0(struct CPUBreakpoint *, env->num_triggers);
>       env->cpu_watchpoint = g_new0(struct CPUWatchpoint *, env->num_triggers);
> -    env->itrigger_timer = g_new0(QEMUTimer *, env->num_triggers);
> -
> -    for (i = 0; i < env->num_triggers; i++) {
> -        env->itrigger_timer[i] = timer_new_ns(QEMU_CLOCK_VIRTUAL,
> -                                              riscv_itrigger_timer_cb, env);
> -    }
>   }
>   
>   void riscv_trigger_unrealize(CPURISCVState *env)
> @@ -1193,11 +1112,6 @@ void riscv_trigger_unrealize(CPURISCVState *env)
>   
>       g_free(env->cpu_breakpoint);
>       g_free(env->cpu_watchpoint);
> -
> -    for (int i = 0; i < env->num_triggers; i++) {
> -        timer_free(env->itrigger_timer[i]);
> -    }
> -    g_free(env->itrigger_timer);
>   }
>   
>   void riscv_trigger_reset_hold(CPURISCVState *env)
> @@ -1225,7 +1139,6 @@ void riscv_trigger_reset_hold(CPURISCVState *env)
>           env->tdata3[i] = 0;
>           env->cpu_breakpoint[i] = NULL;
>           env->cpu_watchpoint[i] = NULL;
> -        timer_del(env->itrigger_timer[i]);
>       }
>   
>       env->mcontext = 0;
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524..027fe5b46a 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -181,8 +181,11 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>                ? EXT_STATUS_DIRTY : EXT_STATUS_DISABLED;
>       }
>   
> -    if ((cpu->cfg.debug || cpu->cfg.ext_sdtrig)
> -        && !icount_enabled()) {
> +    /*
> +     * Publish itrigger state even when QEMU icount is enabled.  The helper
> +     * runs from translated code after committing the guest successor PC.
> +     */
> +    if (cpu->cfg.debug || cpu->cfg.ext_sdtrig) {
>           flags = FIELD_DP32(flags, TB_FLAGS, ITRIGGER, env->itrigger_enabled);
>       }
>   #endif


