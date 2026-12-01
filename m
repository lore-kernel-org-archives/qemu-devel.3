Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E8F606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ql1I81yR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYXLI-00066M-2a; Tue, 01 Dec 2026 18:33:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYXLG-000662-EN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:32:58 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYXLE-0000na-MA
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:32:58 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so5820303a91.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 15:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796167975; x=1796772775; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iTrglnTwebfAtllBVgnwoFXxGukzESb9r/TfSrLwDXo=;
 b=Ql1I81yR/hTWIS8Q7bhf+0QCQCttHIVawjdzDFLjVezvOvM9CunHylVrndOuOLAkBW
 nKXBsTCJetUhnNFiKHRbRvMq55xX51L5W8wbisZo2xNfarzlTjatQ7s/7W/VgoF9CU92
 p/nEPEz4Dv254VCy5x/xWY091yk0YsMKYOvlI4REyJFBDogSJ5/PgMxOBbKbH+NteI/V
 O7FKnCfMAUsiW+l+CPCZ6sf+7PVML+2KfXKR1LWSj6T6tafabPn/A66Db3kdBbVTaHs/
 TOn+CHaD0B3MQGykTHIDftOzZF/J1tWCw9ct9xZDaxDrFSZEcVcheY9JSVy4hMtFHExB
 C2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167975; x=1796772775;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iTrglnTwebfAtllBVgnwoFXxGukzESb9r/TfSrLwDXo=;
 b=gzy5AXO+cUwY6qRWUD8JGyoIQQn8BzAjlHZAGmSIt5Ht9oHorA6IH0sws16g55FhHu
 M2c5/5slKDgrsydqOEQB6fDHJocPV8+THwG4ubzoHSWCDnXbqBg+E8BGaCwbbX7HZcKu
 XiXJi8fXO3wwcpDcq8RYTZZUkuq3HArA2KCkf5UZuGVQ55u46MEsZwPdRX3sLFcBARLn
 pOxnycnvpdF4GQwyeMGUYSwngNEp5/BGQfdZ7IX50uTukn4UeZW2+lhS99UWkHEn8l6v
 Upu9u12SPnNFxyTYk04faN+G4YNqrKtKkFzPpWj7z1qLWBhw2Zt/SaILWmQxHtaSDUNb
 z0hw==
X-Forwarded-Encrypted: i=1;
 AL+hErEXiPKZtC2IVwzAU8oQM/U2F1XM7CXO1FW/m5mHHWtXZTIIKdv0vNTJ3fbsJBFOmxCTUzIOsYPdIbyY@nongnu.org
X-Gm-Message-State: APuU4Z/ght51ymJbgeUWY8NZhUi4MR6rCC055emlL1o3Z/yCQPllYvld
 c86/FWDgk/6E5qX8g2MYBXeKvXR6uXu4ZN1FrkSC/hQvL/T95YFMo/cG04M7zFzZkn8=
X-Gm-Gg: AZFdTZe2Te7urnrXjNEI1bBrrS6Ve6jf+5nGRHrbqo7cL7DlGd+4OvqrHeAPoJSQ92j
 E7tJHp9flxh1tyPfojV6VOOd7CDXMXCArvEs/S9pvenqDKOLdTqnNxNUOSCfI1h6FBc7JS66A/O
 rDavf/nSEk5jHLYlzDqd3jKtmDD7hxJxhDRoHCw0mqbtdvuSNQwluYu0R2NbSbr/fL9uRjISOiz
 4KubTTtDyKJxFXnf9EX+TtknJIGwp46kEmbCN61+fQahzZgi3Y6tLiT5yIUGs0bp1934FY4NxeO
 fVbx77ANTYiyamISydtxASgJkbTtrooN3YBluG9Zp7yUbXNVqDiX6DlE6ip+2UKFHu0dnwAottJ
 SplqI5430nQ9aOSnFXpv43WdJ9NGoRD0751HxUFgxsmihIuPz6VKECrqluFhRLmpWvDwNFICmPn
 GmNjdrYtkozXGb2APpM/iX4bxPCFzkMrlu9J1aXwvfnXM8RV/HOMaLpBfaSoKvJG8kYhLqGDpDr
 QwlOLughFIOgSD7dIUYP4tQ10HNK8Y6u3gDZqeH1ZT/VRDk0g89fDe50WDuDzroftYok5b3gKjd
 vBaZ8btoWsCxaqlRLh+PsoQmWa5EYwI6AnD0mGF574bVH2+yhfSFSTFgyW6HwaiwCnnbwA==
X-Received: by 2002:a17:90b:3ec3:b0:3b5:2cc8:23a0 with SMTP id
 98e67ed59e1d1-3b52cc823f9mr19515369a91.41.1796167975040; 
 Tue, 01 Dec 2026 15:32:55 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b0f482bdsm44314341a91.14.2026.12.01.15.32.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 15:32:54 -0800 (PST)
Message-ID: <0e61e0a2-9b6d-4a66-974e-58bf66517016@linaro.org>
Date: Tue, 1 Dec 2026 15:32:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 03/11] target/arm: translate-a64: query whether the
 page is an EGP
To: Mohamed Mediouni <mohamed@unpredictable.fr>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
 <20261201000426.84449-4-mohamed@unpredictable.fr>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201000426.84449-4-mohamed@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 16:04, Mohamed Mediouni wrote:
> +/* Disambiguating between EGP and GP, for FEAT_BTIE */
> +static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
> +{
> +#ifdef CONFIG_USER_ONLY
> +    return false;
> +#else
> +    CPUTLBEntryFull *full;
> +    void *host;
> +    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
> +    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
> +                                  false, &host, &full, ra);
> +
> +    assert(!(flags & TLB_INVALID_MASK));
> +    return full->extra.arm.enhanced_guarded;
> +#endif
> +}
> +
>   static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
>   {
>       DisasContext *s = container_of(dcbase, DisasContext, base);
> @@ -11213,6 +11235,12 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
>   
>       if (dc_isar_feature(aa64_bti, s)) {
>           int btype = EX_TBFLAG_A64(s->tbflags, BTYPE);
> +        bool btie = false;
> +
> +        if (dc_isar_feature(aa64_btie, s)) {
> +            btie = is_enhanced_guarded_page(env, pc, 0);
> +        }

This translation-time check is incorrect.  It must be a runtime check, 
like gen_helper_guarded_page_check() or gen_helper_guarded_page_br().


r~

