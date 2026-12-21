Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE13C606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:20:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfWkD-0007c9-0c; Mon, 21 Dec 2026 01:19:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xfWjy-0007Yu-QX
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 01:19:23 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xfWju-0004TQ-Ql
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 01:19:22 -0500
Received: from loongson.cn (unknown [10.20.42.62])
 by gateway (Coremail) with SMTP id _____8CxPtPZxChr6LsqAA--.50849S3;
 Mon, 21 Dec 2026 14:19:05 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJCxtMzXxChrrM8_AA--.33528S2;
 Mon, 21 Dec 2026 14:19:03 +0800 (CST)
Subject: Re: [PATCH v2] target/loongarch: Report the 3A6000 identity for LA664
To: Xinyu Li <precinctlxy@gmail.com>, qemu-devel@nongnu.org
Cc: 17746591750@163.com, lixianglai@loongson.cn
References: <20261221050738.182283-1-precinctlxy@gmail.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <f5ca11e4-a8f0-534d-2899-d3f2e78231cd@loongson.cn>
Date: Mon, 21 Dec 2026 14:20:13 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221050738.182283-1-precinctlxy@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJCxtMzXxChrrM8_AA--.33528S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7CFyUAw1DCrWUZw1UGw4xZrc_yoW8uryDpr
 ZrZ3Waga10qFZrAwnrCa45Wr4kXr4rGr42ga1Iqryxurs8Zr18WF18t39rZFyDJ3W8GFyS
 qFyFvw15Zay7X3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
 6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
 Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
 14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCYjI0SjxkI62AI1c
 AE67vIY487MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
 rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtw
 CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
 67AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr
 0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU25Ef
 UUUUU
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



On 2026/12/21 下午1:07, Xinyu Li wrote:
> LA664 inherits the LA464 processor ID, so Linux reports an LA464 core
> and GCC selects -march=la464 for -march=native.
> 
> Set the 3A6000 PRID and IOCSR model name in loongarch_la664_initfn().
> The max CPU inherits both values from la664.
> 
> Fixes: 2dfba02c3050 ("target/loongarch: Add la664 CPU type")
> AI-used-for: code
> Signed-off-by: Xinyu Li <precinctlxy@gmail.com>
> ---
> Changes since v1 (Bibo Mao)
> - Keep the inherited 3A5000 device tree compatible string.
> - Update CPUCFG0 and the IOCSR name directly in loongarch_la664_initfn().
> - Keep loongarch_host_initfn() calling loongarch_max_initfn().
> 
> v1: https://lore.kernel.org/qemu-devel/20261218170600.2627026-1-precinctlxy@gmail.com/
> 
>   target/loongarch/cpu.c | 4 ++++
>   target/loongarch/cpu.h | 1 +
>   2 files changed, 5 insertions(+)
> 
> diff --git a/target/loongarch/cpu.c b/target/loongarch/cpu.c
> index 1f3022265a..9697597c34 100644
> --- a/target/loongarch/cpu.c
> +++ b/target/loongarch/cpu.c
> @@ -468,6 +468,10 @@ static void loongarch_la664_initfn(Object *obj)
>   
>       loongarch_la464_initfn(obj);
>   
> +    data = FIELD_DP32(cpu->env.cpucfg[0], CPUCFG0, PRID, 0);
> +    cpu->env.cpucfg[0] = FIELD_DP32(data, CPUCFG0, SERID, PRID_SERIES_LA664);
> +    memccpy(&cpu->env.cpu_id, CPU_MODEL_3A6000, 0, 8);
> +
>       cpu->env.cpucfg[2] = FIELD_DP32(cpu->env.cpucfg[2], CPUCFG2, HPTW, 1);
>       cpu->ptw = ON_OFF_AUTO_AUTO;
>       cpu->env.cpucfg[1] = FIELD_DP32(cpu->env.cpucfg[1], CPUCFG1, MSG_INT, 1);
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
Reviewed-by: Bibo Mao <maobibo@loongson.cn>


