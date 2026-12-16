Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79376606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TwzGQUAD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t5tfm7je
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdm1s-0007lu-NP; Wed, 16 Dec 2026 05:14:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdm1q-0007lO-0n
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:14:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdm1o-0000ZP-GL
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:14:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797416071;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
 b=TwzGQUADFTfvlp1Q0pjmEDf7IGlQSORfQy9k+gQWa1SsB3kE2P9icUZx+sV+wz7ZKOrEB2
 XKluczKnY8G8iGG7ZQw3Gc7xZYBXMR7iP0IyigpnzUn5mdbo2aSwsp3b9mwFf2C5/G4MfH
 WzaX1CbGOQETbza4hUDqVCWEotSOyFQ=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-480-fv0lWPTGPpGFJVzskIbW_Q-1; Wed, 16 Dec 2026 10:14:28 +0000
X-MC-Unique: fv0lWPTGPpGFJVzskIbW_Q-1
X-Mimecast-MFC-AGG-ID: fv0lWPTGPpGFJVzskIbW_Q_1797416067
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4cdb04d7ecaso1544747f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797416067; x=1798020867; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
 b=t5tfm7jes8QV6X5t/0S7WjvxAJsxh0u6aLwR+JsPcQmm7v9OoZ+UuKHDHoqxlpKI62
 0/4MR8hWrRdtLjxnvoloDAXw6RCuvkcnoSOTeGJuTMSxqBn3qoKMmVzRRic5TqKpryEQ
 p6Z41JAAyjZEfA0o85O6V9eVaVVPPkdSjLkH5W2yrxPrAmcbyuzM6OKgyf/ArT95Lm2j
 QNwX2HIRw2vSX9f3Qc7pH61Nn24m0qAECCCiuCFU/iZx6w5Wo1yHsO3bl0hdORxI1Msi
 Xppof06CvF5x/KEnT0jlUSRrqMQZNP0Xwji6Qc0QiOuASuHVSJnAav2y6fuO23I1wR8t
 kcKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416067; x=1798020867;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=McJfRXjuG9DsHK2nh2kO8M/vDSb6YQtz1cmDXn+m55Q=;
 b=AlMFxFUxcC5WM0OYK4UPLPNYtoCWfVIcPhxrV55eVaf575VTYN0qDiqo0pHSj4gYBi
 I8Lbr+TUjzNItYedZNYl2v90KPMtPubpZKMBV1b7fqsbKPo+sYIbUi1l+ZJQvUCP+Lwu
 KLuw8ZugUyJAqhmnEM+2LLiZXqnH8AAAE0M83RSOIST3xKE+dKf/dcoiDJ4wfGmNsKF+
 2MctcTwrYNZVAErAYQYWkpwmht9sg+2NVZKiZEN5KEUn1sx0huMtfDNcrd3uPQJvIg/1
 Z0ttwuh05X6jjVxq7NhtInkZTNC5Ewy7gRFX9+40R9+mEZZHEVdH3Ai39dh+Fl093lWx
 dNdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF26xNqw2f8snNNWpTgtswgfirxgQ8vp+IEK1K6jjVXquX5WnjUz9wPSOOGxyITIR614hreA5Jy+72o@nongnu.org
X-Gm-Message-State: AB4q+uHMl9waWMb0/qWbcDnwMeS8AWrh35flJ+E83ik7AyrYVJOW6ya0
 HEhgG6ZShLQrDjXDBYX4PgwVuHRvm+PjS4kKQENdiCbZsgqSVZCaiGQX29vQdPOUTxu9+SzE4PC
 KSwcVXABTuj8sHuSkhuIzzofnELczgSoQKFbTEGOEpl/h9bkZkuvfqR+b
X-Gm-Gg: AZFdTZcaLDnzJJGtUoi19sDqGylWFro+UVVdQNblfRIMa1bXQYfP9n1g+T79TfOzFyj
 lXWjTXqp8GxVDy5vSGltvwbBqF+oRPGGDh3KH1Cfnhup/FV8QzKArgxdzRN5Jz8JGnsj9eIERqv
 1P1sTWH4xpxwxyRs1Yr8IDT8W2AnIc+XYPDddoNBPdxYMI5/ky15rAGWe8zqcgRAM8rW/K+LuVG
 SNYAc1aL1cdpaa36djCRlguwaD7pkSauJ6K7xoYH9H5gftZguuMaenQIl1JLuo4OwvLJMO3CvHL
 RMpUXMSSksNvYjifwznO3nDAQkEZzkRqPtA2W/1dugpQtTbKL7sv0RdCF5h9/JsYuj2mkw1Uu5Y
 955H97NuGlGuHYvdcC2WuKQfr/kCfbk3lUpQsVsWUePxHelXjtyzmraJLuPa4MwzECY0spBBWnj
 s9mwZbLTCgcfHanB+iZJM30uWExWs=
X-Received: by 2002:a05:600c:348a:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bd936c96efmr33799515e9.31.1797416067173; 
 Wed, 16 Dec 2026 02:14:27 -0800 (PST)
X-Received: by 2002:a05:600c:348a:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bd936c96efmr33799075e9.31.1797416066864; 
 Wed, 16 Dec 2026 02:14:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8968fc11sm128736875e9.0.2026.12.16.02.14.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:14:25 -0800 (PST)
Message-ID: <c35aaf8b-fa97-4bcd-abc8-0ab5278550d9@redhat.com>
Date: Wed, 16 Dec 2026 11:14:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 07/21] target/arm/kvm: handle writeback to DCZID_EL0
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-8-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-8-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 4:39 PM, Khushit Shah wrote:
> As DCZID_EL0 is not exposed by KVM, check values set by named CPU models
> (or users) with the host value of the register. KVM does not trap this
> register and the guest reads the host value. Hence, do not allow setting
> any other value to the register.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

> ---
>  target/arm/kvm.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index 2253e7cc09..d908a14967 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1316,6 +1316,21 @@ kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
>  
>      reg = &arm64_id_regs[index];
>  
> +    if (index == DCZID_EL0_IDX) {
> +        /* Not exposed by KVM; compare with the host value */
> +        asm volatile("mrs %0, DCZID_EL0" : "=r" (current));
> +        currentfv = extract64(current, lower, length);
> +        if (currentfv != newfv) {
> +            error_setg(errp,
> +                "ID register field %s.%s: fail to apply new value=0x%"
> +                PRIx64" (current is 0x%"PRIx64")",
> +                reg->name, field->name, newfv, currentfv);
> +            return -1;
> +        }
> +        *appliedfv = currentfv;
> +        return 0;
> +    }
> +
>      kvm_idx = idregs_sysreg_to_kvm_reg(id_register_sysreg[index]);
>  
>      ret = read_sys_reg64(fd, &current, kvm_idx);


