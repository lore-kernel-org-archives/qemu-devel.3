Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C524A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvGtX+nT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n90LKfSu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlqy-0003nr-Sn; Wed, 16 Dec 2026 05:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdlqx-0003nb-Vs
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:03:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdlqv-0007Kc-Ls
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:03:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797415395;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
 b=VvGtX+nTF9JXBjIIeShOzV4mBYcUpTQZyE8SV872wmFYnYw5HGWApdTcZ7RQOWZfxjAvjV
 WRgmudMl012uswwUpDWUsvddd0Jbul72bklLGFYsBq2yzD02mkn9VvuGN0218Avtt3FNJ8
 8tkidcWItWrMdEeZLcB9Fjzh9rTW+fE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-AdBtCdK9Plu2Lgz7TIdJRw-1; Wed, 16 Dec 2026 10:03:14 +0000
X-MC-Unique: AdBtCdK9Plu2Lgz7TIdJRw-1
X-Mimecast-MFC-AGG-ID: AdBtCdK9Plu2Lgz7TIdJRw_1797415393
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4e37b35f721so1302026f8f.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797415393; x=1798020193; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
 b=n90LKfSu8drFG1qnirHabtTO4lHUEQ+E4dsBZ6sjSJxxHh8tRCyfvGpXibBwO/KnR/
 z7b+yFMxCOTdCNJGA3xXDtazUNbe4BLPxZlW6IQ+2EFdwE+/ZtkcH3IUmOGzDRPw9UWF
 073ipaxlDuFbVyDUzdwOpuxHwlfmb566nN+CoJF2h0hqCbGiYL64UIBGbrIDv6A9bSoN
 ht/4wk6kbrbTPQlbOTiYeOdBD7DFZKzmykLki0hg9jlC9YKMVutOexwFHMdTeJ7q+3ue
 B5r318b5EUabdIilgLNmNZql3ihbzAcNdUeCom4nWhmMS7sPcXl4ILwR1zRHUaLU6aSb
 twow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415393; x=1798020193;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
 b=0ieZ1yUTHv5xWpD4xx3VGczZ6lbXdMbOlB+G0rvpKeXvrWOlVrV1uXRhkOr2k0ve6s
 D4og+rvQn/AXug/jhplo6iVyWYUzZ0hrKOqwh+9PBPNvvVGmnppS3uwYOeF9FbDi4qAg
 ac33CPuVpadqxRUHKwtmMyoWJNj20ZkPWYJBbo66dJdLEjam7J5gNoUwh2hO7lzFpdPv
 q5Oe14MrcD1B4Has9JwrMWbZMYiwaqkj6BIucbOEZuZbG1wt3Hf30DXBGPIeg/UYkPGS
 +KcRPg412dQ2BmPeFSFaZiuGnvCB63GayQASEuKXz8BnC2GiZwvkt2p8bQuM8Hf2EB5Q
 CWGA==
X-Forwarded-Encrypted: i=1;
 AL+hErFfUa8S1xkOxt9zLp6YLR4wQaZ2KzkRZrJly4+WpO3D6JHXfkZA8v1ZaJg0ctG/2DCEkiav2YfS5Pdt@nongnu.org
X-Gm-Message-State: AB4q+uHkNiFmFG6u9DXKM6+G/H12TNmEhWUxYTiybAXjX/29m3g/juAl
 fIrtcAOjPYQT5x82CYMd1mMAeZP/T0QKfjc0+qbrWSZl8iox0AaTqMqnbpD0K+TYQ1vcyFfpg/k
 8QfvtRuXbo+CZJHZDoSE3njexEqCskm+4wwQaqCHnvGLfLSj9JxMjiPjW
X-Gm-Gg: AZFdTZd1pov4nDSmgWqChCMFRLZJXxu+dHM+ds68uD0wpIRgBS6eBxo3Ct8D7MLnxJV
 +O9AYhu8FcHwpcvwoP3RpbZuYpuVKdMAkj0zbFAif66uC/z/2w0SdiDNnGO8S0QpCmAU65DQD5a
 UvkBDGgeCEHoHVa0IvdnX7GW0dQ05HJ8+69UiH07pGJli295gnTya2YbchJCgoTfrn+hsnjy/PK
 R14M25asSYbGZKf210A1Vj6d7aRV7Mx7/B7A8UcDLScpc5WkGhMpGEgGo/thB1g5bMZuoZQPcTN
 ElxTRc1lpWZui2gqReoajWx50bBcU5x8/Q9pKa/6/2WXHD1SDj499nftCiHcJwVXmjLNN7Kwgpl
 MFKO3mDDznkgv82xRPdWr5kkyLZgTV9KAds26Vrs0BbeCJp2OKjNJO70IE5CESr9NVqmTf8a+TM
 E/3HlqwCVMouVUQvOcNGx9SZQcflU=
X-Received: by 2002:a05:6000:2087:b0:48e:b62:d133 with SMTP id
 ffacd0b85a97d-4ea7a886acfmr2946217f8f.5.1797415392705; 
 Wed, 16 Dec 2026 02:03:12 -0800 (PST)
X-Received: by 2002:a05:6000:2087:b0:48e:b62:d133 with SMTP id
 ffacd0b85a97d-4ea7a886acfmr2946150f8f.5.1797415391919; 
 Wed, 16 Dec 2026 02:03:11 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f26a9sm4756020f8f.47.2026.12.16.02.03.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:03:11 -0800 (PST)
Message-ID: <9a808fe1-1ef3-4492-9b12-c536bd90aa5c@redhat.com>
Date: Wed, 16 Dec 2026 11:03:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 06/21] target/arm: skip creating SYSREG_ properties
 for few ID registers
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-7-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-7-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Few ID registers (and fields) should not be written back to KVM as
> either KVM does not expose them, or KVM own's them, or QEMU does not
owns

> properly support them.
> 
> Those are:
>   - SMIDR_EL1: KVM currently does not support SME and hence also does
>     not expose this field to the userspace (no r/w).
>   - GMID_EL1: KVM does not expose this field to the userspace. This is a
>     genuine miss when MTE is enabled for the guest.
>   - MPIDR_EL1: It is per vCPU register which KVM owns, let's not create
>     a property for this.
>   - AA64PFR0/PFR1.GIC: This is owned by gic-version property and we
>     should not allow user to writing to it.
to write it. Actually you could and check it matches gic-version prop

>   - CLIDR/CCSDIRx_EL1: CCSIDRx is not correctly exposed today (no
CCSIDRx_EL1

>     properties for DEMUX registers and the normal SET_ONE_REG path used;
well the fact DEMUX regs are not exposed as props is a choice of this series and prereq series and if I understand correctly nothing would prevent us from writing/reading CCSIDRx_EL1/CCSELR using   regular KVM_SET|GET _ON_REG with KVM_REG_ARM64 | KVM_REG_SIZE_U32 | KVM_REG_ARM_DEMUX
    | KVM_REG_ARM_DEMUX_ID_CCSIDR | csselr_index

>     Let's not expose them till QEMU properly supports these regs)
> 
> DCZID_EL0 is an exception to these are it's not exposed but we can
> verify if named CPU models (or user) sets the same value as host or not.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/cpu64.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
> 
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index f09ad6308c..b473b0fe9e 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -835,6 +835,35 @@ static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>      return NULL;
>  }
>  
> +/*
> + * List of ID registers and fields, which cannot/should not be written to
remove comma 

> + * KVM in normal scenario.
> + */
At first reading this was a bit confusing so see a mix or reg names and prop names. Wondering whether it would be cleaner to have a list of regs separate from a list of reg fields

> +static const char * const sysreg_prop_skiplist[] = {
> +    "SMIDR_EL1", /* no KVM SME support; not exposed by KVM */
> +    "CLIDR_EL1", /* no proper support in QEMU to expose cache ID regs */
Maybe move the comment above to cover the next 3 regs and remove /* ... */ below

> +    "CCSIDR_EL1", /* ... */
> +    "CCSIDR2_EL1", /* ... */
> +    "GMID_EL1", /* not exposed by KVM; genuine miss when mte is enabled */
> +    "MPIDR_EL1", /* per-vCPU instance */
> +    "SYSREG_ID_AA64PFR0_EL1_GIC", /* owned by gic-version */
same, move above.

> +    "SYSREG_ID_PFR1_EL1_GIC", /* ... */
> +};
> +
> +static bool aarch64_sysreg_prop_skipped(const ARM64SysReg *reg,
> +                                        const char *prop_name)
> +{
> +    for (int i = 0; i < ARRAY_SIZE(sysreg_prop_skiplist); i++) {
> +        const char *entry = sysreg_prop_skiplist[i];
> +
> +        if ((reg->name && g_str_equal(entry, reg->name)) ||
> +            g_str_equal(entry, prop_name)) {
> +            return true;
> +        }
> +    }
> +    return false;
> +}
> +
>  /*
>   * SYSREG properties that are known to map to vCPU init flags and should be
>   * pre-applied or checked for consistency before vCPU is created.
> @@ -1148,6 +1177,11 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>              prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
>          }
>  
> +        if (aarch64_sysreg_prop_skipped(reg, prop_name)) {
> +            g_free(prop_name);
> +            continue;
> +        }
> +
>          object_property_add(obj, prop_name, "uint64", &uint64_type_info,
>                              get_sysreg_prop, set_sysreg_prop, NULL, field);
>          trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
Thanks

Eric

