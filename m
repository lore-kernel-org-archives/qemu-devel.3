Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC97606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 02:11:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfSrD-0006uH-Re; Sun, 20 Dec 2026 21:10:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xfSr9-0006u8-CM
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 21:10:31 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xfSr6-0005Jr-L0
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 21:10:31 -0500
Received: from loongson.cn (unknown [10.20.42.62])
 by gateway (Coremail) with SMTP id _____8BxbdCJiihrya8qAA--.10844S3;
 Mon, 21 Dec 2026 10:10:17 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJBxJs2Jiihr9rs_AA--.17920S2;
 Mon, 21 Dec 2026 10:10:17 +0800 (CST)
Subject: Re: [PATCH] target/loongarch: Report the 3A6000 identity for LA664
To: Xinyu Li <precinctlxy@gmail.com>, qemu-devel@nongnu.org
Cc: 17746591750@163.com, lixianglai@loongson.cn
References: <20261218170600.2627026-1-precinctlxy@gmail.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <423c9265-5bc0-c02b-6e74-f044b8b70acd@loongson.cn>
Date: Mon, 21 Dec 2026 10:11:27 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261218170600.2627026-1-precinctlxy@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJBxJs2Jiihr9rs_AA--.17920S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxAw1fXFW7Cry3tFWxAryDtwc_yoW5Aw13pr
 9rZFya9ay8XFZrJa47Zas8Wrs8Xr4fWr42v3W3t348Crn5Zry7X3W8tanxZFyDJay8WFyS
 qF40y3WUWa1xJ3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
 Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
 8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AK
 xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
 AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
 14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
 kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
 wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
 4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8czVUUU
 UUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/19 上午1:06, Xinyu Li wrote:
> LA664 inherits the LA464 processor ID, so Linux reports an LA464 core
> and GCC selects -march=la464 for -march=native.
> 
> Set the 3A6000 PRID, IOCSR name and DT compatible string for la664 and
> max. Keep the host CPU's existing defaults by sharing only the LA v1.1
> feature initialization.
> 
> Fixes: 2dfba02c3050 ("target/loongarch: Add la664 CPU type")
> AI-used-for: code
> Signed-off-by: Xinyu Li <precinctlxy@gmail.com>
> ---
>   target/loongarch/cpu.c | 17 +++++++++++++++--
>   target/loongarch/cpu.h |  1 +
>   2 files changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/target/loongarch/cpu.c b/target/loongarch/cpu.c
> index 1f3022265a..b0bcac6310 100644
> --- a/target/loongarch/cpu.c
> +++ b/target/loongarch/cpu.c
> @@ -461,7 +461,7 @@ static void loongarch_la132_initfn(Object *obj)
>       cpu->ptw = ON_OFF_AUTO_OFF;
>   }
>   
> -static void loongarch_la664_initfn(Object *obj)
> +static void loongarch_init_v1_1(Object *obj)
>   {
>       LoongArchCPU *cpu = LOONGARCH_CPU(obj);
>       uint32_t data;
> @@ -487,6 +487,19 @@ static void loongarch_la664_initfn(Object *obj)
>       cpu->env.cpucfg[3] = data;
>   }
>   
> +static void loongarch_la664_initfn(Object *obj)
> +{
> +    LoongArchCPU *cpu = LOONGARCH_CPU(obj);
> +    uint32_t data;
> +
> +    loongarch_init_v1_1(obj);
> +
> +    data = FIELD_DP32(cpu->env.cpucfg[0], CPUCFG0, PRID, 0);
> +    cpu->env.cpucfg[0] = FIELD_DP32(data, CPUCFG0, SERID, PRID_SERIES_LA664);
> +    cpu->dtb_compatible = "loongarch,Loongson-" CPU_MODEL_3A6000;
I think that it is not necessary to modify dtb_compatible here, 
dtb_compatible is for compatible CPU type, and la664 is compatible with 
CPU_MODEL_3A5000.

> +    memccpy(&cpu->env.cpu_id, CPU_MODEL_3A6000, 0, 8);
If modification with dtb_compatible can be removed, can the modification 
with cpucfg[0]/env.cpu_id be put into loongarch_la664_initfn() directly 
and remove loongarch_init_v1_1()?

> +}
> +
>   static void loongarch_max_initfn(Object *obj)
>   {
>       /* '-cpu max': use it for max supported CPU features */
> @@ -571,7 +584,7 @@ static void loongarch_host_initfn(Object *obj)
>       uint64_t cpuid;
>       LoongArchCPU *cpu = LOONGARCH_CPU(obj);
>   
> -    loongarch_max_initfn(obj);
> +    loongarch_init_v1_1(obj);
With host type, I think that it is ok to call loongarch_max_initfn() 
also, since cpucfg[0]/env.cpu_id will be overwritten in the following 
sentences.

Regards
Bibo Mao
>       data = get_host_cpucfg(0);
>       if (data) {
>           cpu->env.cpucfg[0] = data;

> diff --git a/target/loongarch/cpu.h b/target/loongarch/cpu.h
> index 8dae4e12cf..0d39e3aea1 100644
> --- a/target/loongarch/cpu.h
> +++ b/target/loongarch/cpu.h
> @@ -327,6 +327,7 @@ typedef struct CPUTimerState {
>   
>   #define CPU_VENDOR_LOONGSON   "Loongson"
>   #define CPU_MODEL_3A5000      "3A5000"
> +#define CPU_MODEL_3A6000      "3A6000"
>   #define CPU_MODEL_1C101       "1C101"
>   typedef struct CPUSysState {
>       /* LoongArch CSRs */
> 


