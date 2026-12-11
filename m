Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223BC606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GxLiakri;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H26ETa+U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbwU3-00030J-8P; Fri, 11 Dec 2026 04:00:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbwTw-0002yx-1Z
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 04:00:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbwTu-0007Eg-EC
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 03:59:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796979597;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
 b=GxLiakriFKPPHhQu3rxJm8KuU7W6D6+iJ23e1UmrTXOuzLpawi4QUSFLgj4f0gin/usGhP
 D3qV0OqdrfkdKb7SNxILfcBo90BKgI9PRyf1YvZYz7BrX9ts9fU/0Wp4d7zjXuhGQavLOn
 u1J/6SpErTzzTxaFOg2eaKLqyDSdRJE=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-140-uBeKlFhJNcyPT5L1SNG1Pw-1; Fri, 11 Dec 2026 08:59:55 +0000
X-MC-Unique: uBeKlFhJNcyPT5L1SNG1Pw-1
X-Mimecast-MFC-AGG-ID: uBeKlFhJNcyPT5L1SNG1Pw_1796979594
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a009f82bedso5480085e9.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796979594; x=1797584394; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
 b=H26ETa+U9mRv+DDTP7OxTGkjny4MBNif/LfR6FYFT2+g/H+C8b09xVCiIHUYc0bfZx
 i3JUyI5f6arjHwnzhKDW1VY56ho9Etc0gqJPiQ4vLfEEld1lGFnnH64uapyhZL0Th3Mk
 cNwCP3zcshQGp1WAyp0oDotN3CtFSmVHO85bk1ECP8F3o5DtOGM9Sl1XquLdZBXtSj11
 WIR7/GTW2qUeFF82Oo5xl5ATjNG6H74WjPrKBqvzEWykwHZTyUkb1mPkBxSmnxBZ6DqE
 NVkbg2oy2OcVyOuAI+aXVHoiSpOmlEsWijDDKJBO1fCdgx/7ztfdTx14cRs5wNq2Dn+x
 cIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796979594; x=1797584394;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
 b=p2/SabvbxyI4SNz5QDw/Ixbsf8yYtD9PBDUB5crAFZ28Ai/mqsjYQ5II0q5Xp6uoFp
 EkOws/C9r3Wy8icr5Cqstie1QwFXZQROmU1AK7XfVsh7zbYvwyHTEAFgNmIakcq/tMK2
 a9vV7WiiB1V6YZF0FeY225MxZJbreD1oF7pZo9LR7N3MsjSxTtUikUVdTw6Ry8x7Pes/
 9uNJUT1i++wxX8uhEDl17yy1hmMw+TTjgIS5pvqlLQphNexRLShAqFFuZbtMinZELAV9
 eQOvHasq0jkQujmSY3eAmJzTuMDtq7wTgYu7n4+jxeNiAX4pO8JVb+ss67t6x/WvpPiZ
 9CbA==
X-Forwarded-Encrypted: i=1;
 AL+hErGjpWISf4WBo7M4ZrV3UUaJRNALV5IU7CYaPDCFUKu8M2WJIDzwSZwWC+uG7uYl+fhf3ehjQLwE9Ixp@nongnu.org
X-Gm-Message-State: APuU4Z8AEp9BKhTyI0EvIhYyOPyxwr3sHt8c3dxApsM2FC2SU8HkZavg
 qh9OEhRm3pyz+Z8GcUa+S+YfVu4XjbYG6DySI9N3O9GUTEgAPUZ5q3NFK5se/hmyeoaWTlgcvop
 uh3pYzZIXkaRmMQKoSQ3DrPWzRqp3cSt5nt1vw6SaIXqFxJNdAKQBd0Ca
X-Gm-Gg: AZFdTZf4rtIO4Gzqwh23W0myLAW2xXZGAXyQuDB/0PVT4HCxrNIHlyuqryUyoT9ekmL
 /GKlwNc4vm3c+Ek6kpQJWtr1/Rz3M7SCLyjSgfyxxU7N5kgChOU6C3GYbK9Pgf0ejVsnQ+f1XiJ
 u1gRPfvvVdCt3GgoCny46uxqjZmkYQaWhjqOAxiFCfkLeLXkmc5FQYa0scuvIre/gxh1PTlmmbd
 aGAylB0wdDBxnTKdj7XV3Ad9MMSmi+7Lnq+c0cDt0rekCMVmOPDrPaeqXY79Dw5rzL3cTz6WJ6V
 kyRVJTXeWb6M8Rl8kClv1IlhLniFx+IqQSMT7opd2wSGCzcuZEYOuSljs8mjDFkmpr/1rlUSyPD
 7m65QW5jBSoGQvO6Gv74agVzIUSfVNK78orv5eVHUU7FBOci+mJSH7VI1Tbd+8n12uhPvOKw0if
 AVvm5xDLM3ydAZtY2Z
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bc27a3f11emr33962065e9.28.1796979594403; 
 Fri, 11 Dec 2026 00:59:54 -0800 (PST)
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bc27a3f11emr33961735e9.28.1796979594030; 
 Fri, 11 Dec 2026 00:59:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f6ee123sm4082641f8f.4.2026.12.11.00.59.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 00:59:52 -0800 (PST)
Message-ID: <c20e17e4-1848-45c7-91a2-bf31a12ec1ab@redhat.com>
Date: Fri, 11 Dec 2026 09:59:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 02/21] target/arm/kvm: enable writable
 implementation ID registers
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-3-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-3-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Enable KVM_CAP_ARM_WRITABLE_IMP_ID_REGS if the host kernel supports it.
explain again what it does, ie.
lets userspace override the PE implementation ID register: MID8RlE1, REVIDR_EL1, AIDR_EL1.
> This allows QEMU to write implementation-defined ID registers (MIDR,
> REVIDR) so that named CPU models can present the intended values to the
> guest instead of the host value.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 
> -------
> Guest errata management will require Shameer's RFC as a prerequisite:
> https://lore.kernel.org/qemu-devel/B789DAF5-F8F9-444C-B0FF-4CA0081AFDED@nutanix.com/
point to Shameer's RFC V2:
https://lore.kernel.org/all/20260911152754.706518-1-skolothumtho@nvidia.com/
> ---
>  target/arm/kvm.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index a06f873956..bcabf31bb3 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -783,6 +783,13 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
>          }
>      }
>  
> +    if (kvm_check_extension(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS)) {
do we want to expose the REVIDR and AIDR props if the capability is not advertised by the host?

Eric> +        if (kvm_vm_enable_cap(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS, 0)) {
> +            error_report("Failed to enable "
> +                         "KVM_CAP_ARM_WRITABLE_IMP_ID_REGS cap");
> +        }
> +    }
> +
>      if (s->kvm_eager_split_size) {
>          uint32_t sizes;
>  


