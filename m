Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0998C606A335
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ts+3umZj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ95y-0006MV-Kg; Thu, 03 Dec 2026 10:51:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ95v-0006Ia-BU
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:51:40 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ95s-00069t-8a
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:51:39 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso43275e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313095; x=1796917895; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Stuza0SDIQ56gL97hxkydJZaUqqyEz35Hk0olo6Twzk=;
 b=Ts+3umZjFk6aJjz1pCnSMVWQ4o4Qr5i7/vyy2+QhVjodnpou8Odzqa6eOrcOfpbHcv
 8TiXVDHAQyd6CCg+/orXhGYbNfNk9KeaOEEm7vPa/xAkSMpdbvVP0B3L7mwUwMtJzxnd
 jiGLFAyj5VjL2FKhqcyF+6Kfy/xX6T2qiuLMquRSXE3dDdIKMdg7klO+DapiRW8YUQyk
 2AsJqBmakv7hPhL+7ZhtSHg3mzVgVI/EdvTOruDXvSmoIrOGXTwoDoDkAiZjJuBPUCK/
 XzZBnDoFUqj0gQsmD2C5Chsc0n4DkLAHH4f6rM80uNACBXTJQAu4WbTJwmzqAh6rJxkC
 2usw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313095; x=1796917895;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Stuza0SDIQ56gL97hxkydJZaUqqyEz35Hk0olo6Twzk=;
 b=h47SG6JCvTo0Y7mtGIw8L3NnPI7komCEZ1johO8q1eJBgt6gViD4apl7MBbUel7Xnx
 h58pubWzrqaXY/h9ytFzom6HwCMS8xVDNE/Ynr9vQoGnZc3N8YN4SiTiQQB4Z3ByTn91
 hA1S0Rflrcz4eJ/Ahz7pZ3JHVzjaKxlmKjhVwlPtfdSppiVY4awfxUI6FBOTpZK+6YRI
 8JzMO1sj/VxAfKEgVdlil/KsLKvJhkeq+DD2RPshfrXZKvVY+Zu9dGBA7cFVkn6S5iC+
 RtRvfsTzHdpkD21iV1R5D0XQEvny0hJmhYAcVImQjQbuv48/89xInLwdgPoelei+OYv+
 hz5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFC3uxvqAkswmQHJX7qEX/3n1fVpdjei100f+wjSXBIxoNaswfNKbjlUxlQGQJXTO1l0qqxhfrC3ymH@nongnu.org
X-Gm-Message-State: APuU4Z//2aGHziWpGFPkfKEeP9PBHuEix+AnLm0yHHUHpTRaDVQ+ceMG
 BeqFeYo0h7pZ+D5ap/yS2dbmqDd56PiDg48G+bMpOzwl9oZacqJug9fR2WAxWTJZ4g==
X-Gm-Gg: AZFdTZdxFWY9HTwe0/H9NvwM7I+T14hJzW/gE9YwcaYOWzU0SEklg5Hu4K3yHjxcExW
 U/O/7Efac+RhLhIwwkKL0SLbRDHyP0OVq7ZTIKHTMbxQQltFp9eQnufyabVFRsKqkdA38Ago20/
 psEHEey30+Do5lBOAi6/ADVUVZ3/rVESyEang8wzY4ea+T4lmtjUi6XxmEZEstd0BmIdVn7fT/3
 +q43vYuQHaPUMC1M0pE/Om965V04s4g3E/VlHcYVneOlMvNV9NJwIcWtkOu4JEjvhxj66V1vSUf
 7LOMSfpfMF+BDvXT0wxIW/aGqhGFqMpht0/abNmWFkP6CtaVOvzCyJUzX+eknj5CT7X6+gIcuN2
 mb/xc3UVEOaFwBivwmhCLufs0naWk29PFiBZ1S2XwdcO/Pm8GiOcMgQviZxhshtvrIbUhHYRozD
 bzc2tZHEHDyq4uj5486BlZGVzio6FZzpY7VMWCbbfBZZ7bqjpmAydqIKDNW4Tt5VnEcZfLxjgg3
 Z9/pIckAcLTJl2vtGdtu+NMSIHutXqFH0MKEF8TDRzMVbp36Vb0tvsfu1gnRzMactiMMq6nZF57
 Guqmo0biIiNIrywi6aDamQT7qgpVqaNzLavEF8BBbhkXq9YGWazvwFIHHBVX9aof+a3xLuNfo6o
 oJEkvGhILXEefMj0=
X-Received: by 2002:a05:600c:19d4:b0:4a1:e7fc:fed3 with SMTP id
 5b1f17b1804b1-4bbe2574e2fmr938925e9.13.1796313094257; 
 Thu, 03 Dec 2026 07:51:34 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005f4bdsm78852355e9.9.2026.12.03.07.51.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:51:33 -0800 (PST)
Date: Thu, 3 Dec 2026 15:51:30 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 13/35] hw/arm/smmuv3: Pass sec_sid into cmdq consume
 path
Message-ID: <axGQAgs37K1ktzda@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-4-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-4-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:47AM +0800, Tao Tang wrote:
> Make smmuv3_cmdq_consume() security-state aware by passing sec_sid
> from smmu_writel() call sites (CR0/GERRORN/CMDQ_PROD paths), instead
> of hardcoding Non-secure state. The related AddressSpace and MemTxAttrs
> are also obtained based on sec_sid.
> 
> Also move CMD_SSEC legality checking to a single early check before
> command dispatch: Secure commands are rejected on Non-secure queues
> (including future Realm queue) with CERROR_ILL. This removes duplicated
> per-command checks in CFGI handlers.
> 
> Finally, extend cmdq trace output with sec_sid so command processing
> can be correlated with the correct security bank.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Eric Auger <eric.auger@redhat.com>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> ---
>  hw/arm/smmuv3.c     | 47 +++++++++++++++++++++------------------------
>  hw/arm/trace-events |  2 +-
>  2 files changed, 23 insertions(+), 26 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 63a77368035..55b3970bbf2 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -112,14 +112,14 @@ static void smmuv3_write_gerrorn(SMMUv3State *s, uint32_t new_gerrorn)
>      trace_smmuv3_write_gerrorn(toggled & pending, bank->gerrorn);
>  }
>  
> -static inline MemTxResult queue_read(SMMUQueue *q, Cmd *cmd)
> +static inline MemTxResult queue_read(SMMUQueue *q, Cmd *cmd,
> +                                     AddressSpace *as, MemTxAttrs attrs)
>  {
>      dma_addr_t addr = Q_CONS_ENTRY(q);
>      MemTxResult ret;
>      int i;
>  
> -    ret = dma_memory_read(&address_space_memory, addr, cmd, sizeof(Cmd),
> -                          MEMTXATTRS_UNSPECIFIED);
> +    ret = dma_memory_read(as, addr, cmd, sizeof(Cmd), attrs);
>      if (ret != MEMTX_OK) {
>          return ret;
>      }
> @@ -1384,14 +1384,15 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>      }
>  }
>  
> -static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
> +static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  {
>      SMMUState *bs = ARM_SMMU(s);
>      SMMUCmdError cmd_error = SMMU_CERROR_NONE;
> -    SMMUSecSID sec_sid = SMMU_SEC_SID_NS;
>      SMMUv3RegBank *bank = smmuv3_bank(s, sec_sid);
>      SMMUQueue *q = &bank->cmdq;
>      SMMUCommandType type = 0;
> +    MemTxAttrs attrs = smmu_get_txattrs(sec_sid);
> +    AddressSpace *as = smmu_get_address_space(bs, sec_sid);
>  
>      if (!smmuv3_cmdq_enabled(s, sec_sid)) {
>          return 0;
> @@ -1406,19 +1407,30 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>      while (!smmuv3_q_empty(q)) {
>          uint32_t pending = bank->gerror ^ bank->gerrorn;
>          Cmd cmd;
> +        SMMUSecSID ssec = SMMU_SEC_SID_NS;

ssec is overridden below, so no need to init it here.

>  
> -        trace_smmuv3_cmdq_consume(Q_PROD(q), Q_CONS(q),
> +        trace_smmuv3_cmdq_consume(sec_sid, Q_PROD(q), Q_CONS(q),
>                                    Q_PROD_WRAP(q), Q_CONS_WRAP(q));
>  
>          if (FIELD_EX32(pending, GERROR, CMDQ_ERR)) {
>              break;
>          }
>  
> -        if (queue_read(q, &cmd) != MEMTX_OK) {
> +        if (queue_read(q, &cmd, as, attrs) != MEMTX_OK) {
>              cmd_error = SMMU_CERROR_ABT;
>              break;
>          }
>  
> +        ssec = CMD_SSEC(&cmd) ? SMMU_SEC_SID_S : SMMU_SEC_SID_NS;
> +        /*
> +         * A command with SSec == 1 is illegal on Non-secure and Realm Command
> +         * queues and raises CERROR_ILL, as specified by (IHI 0070G.b) 4.1.6.
> +         */
> +        if (ssec && sec_sid != SMMU_SEC_SID_S) {
> +            cmd_error = SMMU_CERROR_ILL;
> +            break;
> +        }

Not all commands have this bit, AFAICT, the other possible value is
RES0, so that check won't hurt but it can be more consistent.

Thanks,
Mostafa

> +
>          type = CMD_TYPE(&cmd);
>  
>          trace_smmuv3_cmdq_opcode(smmu_cmd_string(type));
> @@ -1438,11 +1450,6 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>              uint32_t sid = CMD_SID(&cmd);
>              SMMUDevice *sdev = smmu_find_sdev(bs, sid);
>  
> -            if (CMD_SSEC(&cmd)) {
> -                cmd_error = SMMU_CERROR_ILL;
> -                break;
> -            }
> -
>              if (!sdev) {
>                  break;
>              }
> @@ -1462,11 +1469,6 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>              uint8_t range = CMD_STE_RANGE(&cmd);
>              SMMUSIDRange sid_range;
>  
> -            if (CMD_SSEC(&cmd)) {
> -                cmd_error = SMMU_CERROR_ILL;
> -                break;
> -            }
> -
>              mask = (1ULL << (range + 1)) - 1;
>              sid_range.start = sid & ~mask;
>              sid_range.end = sid_range.start + mask;
> @@ -1485,11 +1487,6 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>              uint32_t sid = CMD_SID(&cmd);
>              SMMUDevice *sdev = smmu_find_sdev(bs, sid);
>  
> -            if (CMD_SSEC(&cmd)) {
> -                cmd_error = SMMU_CERROR_ILL;
> -                break;
> -            }
> -
>              if (!sdev) {
>                  break;
>              }
> @@ -1713,7 +1710,7 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          bank->cr[0] = data;
>          bank->cr0ack = data & ~SMMU_CR0_RESERVED;
>          /* in case the command queue has been enabled */
> -        smmuv3_cmdq_consume(s, &local_err);
> +        smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          if (local_err) {
>              error_report_err(local_err);
>              local_err = NULL;
> @@ -1736,7 +1733,7 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>           * By acknowledging the CMDQ_ERR, SW may notify cmds can
>           * be processed again
>           */
> -        smmuv3_cmdq_consume(s, &local_err);
> +        smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          break;
>      case A_GERROR_IRQ_CFG0: /* 64b */
>          bank->gerror_irq_cfg0 = deposit64(bank->gerror_irq_cfg0, 0, 32, data);
> @@ -1794,7 +1791,7 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          break;
>      case A_CMDQ_PROD:
>          bank->cmdq.prod = data;
> -        smmuv3_cmdq_consume(s, &local_err);
> +        smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          break;
>      case A_CMDQ_CONS:
>          bank->cmdq.cons = data;
> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
> index 3cbb32e917b..8a14daa9252 100644
> --- a/hw/arm/trace-events
> +++ b/hw/arm/trace-events
> @@ -36,7 +36,7 @@ smmuv3_trigger_irq(int irq) "irq=%d"
>  smmuv3_write_gerror(uint32_t toggled, uint32_t gerror) "toggled=0x%x, new GERROR=0x%x"
>  smmuv3_write_gerrorn(uint32_t acked, uint32_t gerrorn) "acked=0x%x, new GERRORN=0x%x"
>  smmuv3_unhandled_cmd(uint32_t type) "Unhandled command type=%d"
> -smmuv3_cmdq_consume(uint32_t prod, uint32_t cons, uint8_t prod_wrap, uint8_t cons_wrap) "prod=%d cons=%d prod.wrap=%d cons.wrap=%d"
> +smmuv3_cmdq_consume(int sec_sid, uint32_t prod, uint32_t cons, uint8_t prod_wrap, uint8_t cons_wrap) "sec_sid=%d prod=%d cons=%d prod.wrap=%d cons.wrap=%d"
>  smmuv3_cmdq_opcode(const char *opcode) "<--- %s"
>  smmuv3_cmdq_consume_out(uint32_t prod, uint32_t cons, uint8_t prod_wrap, uint8_t cons_wrap) "prod:%d, cons:%d, prod_wrap:%d, cons_wrap:%d "
>  smmuv3_cmdq_consume_error(const char *cmd_name, uint8_t cmd_error) "Error on %s command execution: %d"
> -- 
> 2.34.1
> 

