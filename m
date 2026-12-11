Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F18606A684
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYfPML++;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UVIa3vpN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbwJc-0001LM-Le; Fri, 11 Dec 2026 03:49:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbwJb-0001KZ-Ez
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 03:49:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbwJZ-0001EL-IM
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 03:49:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796978955;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
 b=EYfPML++ywltj7+OqTS0grqH6d+ZqtSxwBVwe7NBFQ9rae1984Q0mG+Uh9aC7Oyqiq+Hes
 QjimdHrLRGNWD4zCw19PLCbM3uX+N0Hpy82nkzIFZ8klUR733uCxylwmSXaoKjupsTcWH6
 q1cnsxRJIOlEa1PzZjURgEt+8awqF6Q=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-397-ub_LAHfgNge3FcgAcub2LA-1; Fri, 11 Dec 2026 08:49:13 +0000
X-MC-Unique: ub_LAHfgNge3FcgAcub2LA-1
X-Mimecast-MFC-AGG-ID: ub_LAHfgNge3FcgAcub2LA_1796978952
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e0461e040so529476f8f.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796978952; x=1797583752; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
 b=UVIa3vpNGcNE6ZabHYF1W4yYfITXc1jFMinXKwMhgmoHh6y+hEkR9Q/NdsCJle2nMr
 IWO93YmKx6FB2bo8nA1k/pKu21pdIxZ0sBYjmo1cBkE/PjriCD0xYNHBaA4FPQB8zv25
 IsWH5jJG/uQB3mTBQdCZRSn+bRSrDuadaAoeq8mPjSTfTVM/XPYtXjO05rJBy1e9shRE
 GCMHHztgDqX/OmwOorJMX14I7sS03cAhSePhw4Mmom0W0Cyjxx+1BvWaWtUkHd6vHe3j
 vEVG2lsKESAJgXs+JqvdEHjr9SegClHqA57PIDhRpDmQJ4/zVO43nPoANmNP79K0SU4f
 /3Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796978952; x=1797583752;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
 b=2BKs9GMmWi5WV3AWweWiI4peBAPDeb7Yr25ThsAbeCKqKpN6XbRW5wQdkLelY6pZb/
 Orii2+cgdE0vPkthOczoOPueRVMAGeXmfS84fULbAiSw02bsao4w7h+PY5fUf4vzzjyC
 aCqDI3ywu3esMUTC8fw6bKAaeekrRkBDxQR2sESJGJcfoQZ/8M7AAJ0mIVl5suRn++Iv
 7tnjmbC6EJ0kR52p9R1yOLf2aYB8xTfrgkLY8ADvXU4XocT0cP706M6hb7EPIQb8bunq
 EqhwxYlfytDMCYbs27djy3/qOLY5p3ttATs/jhYCgKg4X+H7kyfh6nhZS1g+UWH88qg/
 8afA==
X-Forwarded-Encrypted: i=1;
 AL+hErHe2ovIeGHzvV+J3QyvgdI0DB2jijTLTAHOMRqhNUI9WWSD1xo9M6eCkESVmVRDIAqlX/AzouDessX1@nongnu.org
X-Gm-Message-State: AB4q+uEOihQCPVxHMnLNtyAsXPvMcqaERbuRPziaoP4BnHecBR0w1sGR
 SIij6EXZAarI2kwJtMmi3vfp9i8X+SHk/Y8H0KK0q6vv3tO+++Xzozg4wRHDzy/g50fl2pn6vta
 0N+k9lFpJvFAqs3KOdhwSkxRrVIIcApBcEnfMsIDi6MpHdfwB7x0xUzdM
X-Gm-Gg: AZFdTZf3MOCNrZa1QsgbRYaLxVebRfwspy5p/O4ZVaMzcmILqaW+45Wrm82Rg8/Zfvl
 5VqllSYm3EH0K5Cu2NL3JohYG6SYzA9SOtvqQbzmrRaNstiNEbxzNXyGfItF0wjmhqV/EGzpN1j
 bmMsjdnJiKLIqzROK/e74cxg+r5lqsw+wBBsmreDonbX6yBhfB5F1QuX9s5Epmgckr2RmjLMZ1H
 AeQHfS5/b0hDSJQuqdGdA1lKwiJMF29UpzfCaUvrD0RVh9mBt4UjYGjDhZK5t+mDQBgAkUtYm0C
 kzFelZzr4bLPkMWjdR1z55Julw839oph3e3kxAl6fl8F5IcEbCMpCvex/gB2aMAbzUP43jIjive
 LveaMAYDz4PxOT5/V/joqdxyzdAEmAFAmhoJ9F2HyvD8B6to3LKLOdEsBp+4Q4Is24pr0YjoD0e
 D9UrV0nt4Rcy5D1wVt
X-Received: by 2002:a05:6000:2988:10b0:4df:5d59:5dc with SMTP id
 ffacd0b85a97d-4e33ddecfcbmr2405810f8f.15.1796978952536; 
 Fri, 11 Dec 2026 00:49:12 -0800 (PST)
X-Received: by 2002:a05:6000:2988:10b0:4df:5d59:5dc with SMTP id
 ffacd0b85a97d-4e33ddecfcbmr2405787f8f.15.1796978952169; 
 Fri, 11 Dec 2026 00:49:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342534683sm3896828f8f.41.2026.12.11.00.49.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 00:49:11 -0800 (PST)
Message-ID: <30d155e1-5b22-4187-80a7-b433a6c73a02@redhat.com>
Date: Fri, 11 Dec 2026 09:49:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 01/21] target/arm: expose SYSREG_ props for
 REVIDR_EL1 and AIDR_EL1
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-2-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-2-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 4:39 PM, Khushit Shah wrote:
> REVIDR_EL1 and AIDR_EL1 are implementation-defined and have no named
> fields in Registers.json.
> 
> Emit dummy VAL fields covering the full register for these registers
> in scripts/update-aarch64-cpu-sysreg-properties.py, then remove the
> special case for these in aarch64_add_idreg_properties(), exposing
> them as SYSREG_ props.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Thanks

Eric> ------------
> Changes from v4 -> v5:
> - Property names are now SYSREG_REVIDR_EL1/SYSREG_AIDR_EL1
> ---
>  .../update-aarch64-cpu-sysreg-properties.py   |  9 ++++++++
>  target/arm/cpu-idregs.h.inc                   |  2 ++
>  target/arm/cpu64.c                            | 22 ++++++++-----------
>  3 files changed, 20 insertions(+), 13 deletions(-)
> 
> diff --git a/scripts/update-aarch64-cpu-sysreg-properties.py b/scripts/update-aarch64-cpu-sysreg-properties.py
> index 86a2d2db84..8c9729bf76 100644
> --- a/scripts/update-aarch64-cpu-sysreg-properties.py
> +++ b/scripts/update-aarch64-cpu-sysreg-properties.py
> @@ -287,6 +287,15 @@ def generate_sysreg_properties_from_registers_json(idregs, raw_json_path):
>          # Sort by decreasing lsbs
>          sorted_fields = sorted(unique_fields.items(),
>                                 key=lambda x: x[1]['lsb'], reverse=True)
> +        if len(sorted_fields) == 0:
> +            # For cases like REVIDR_EL1, add a dummy field covering the
> +            # full register.
> +            sorted_fields.append(('VAL', {
> +                'lsb': 0,
> +                'msb': 63,
> +                'width': 64,
> +                'enums': []
> +            }))
>  
>          for unique_key, bits in sorted_fields:
>              enums_list = bits.get('enums', [])
> diff --git a/target/arm/cpu-idregs.h.inc b/target/arm/cpu-idregs.h.inc
> index b9beda484b..aced4baf4a 100644
> --- a/target/arm/cpu-idregs.h.inc
> +++ b/target/arm/cpu-idregs.h.inc
> @@ -10,6 +10,7 @@
>  /* IDREG_END(REG) */
>  
>  IDREG_START(AIDR_EL1)
> +    IDREG_FIELD(AIDR_EL1, VAL, 0, 64)
>  IDREG_END(AIDR_EL1)
>  
>  IDREG_START(CCSIDR2_EL1)
> @@ -1514,6 +1515,7 @@ IDREG_START(MVFR2_EL1)
>  IDREG_END(MVFR2_EL1)
>  
>  IDREG_START(REVIDR_EL1)
> +    IDREG_FIELD(REVIDR_EL1, VAL, 0, 64)
>  IDREG_END(REVIDR_EL1)
>  
>  IDREG_START(SMIDR_EL1)
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index d4f98d83e8..ba616fe654 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -1092,7 +1092,13 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>              continue;
>          }
>  
> -        prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
> +        if (field->index == REVIDR_EL1_IDX || field->index == AIDR_EL1_IDX) {
> +            g_assert(field->length == 64);
> +            prop_name = g_strdup_printf("SYSREG_%s", reg->name);
> +        } else {
> +            prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
> +        }
> +
>          object_property_add(obj, prop_name, "uint64", &uint64_type_info,
>                              get_sysreg_prop, set_sysreg_prop, NULL, field);
>          trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
> @@ -1120,19 +1126,9 @@ static void aarch64_add_idreg_properties(Object *obj)
>      for (int i = 0; i < NUM_ID_IDX; i++) {
>          ARM64SysReg *sysregdesc = &arm64_id_regs[i];
>  
> -        if (!sysregdesc->writable_mask) {
> -            continue;
> -        }
> -        /*
> -         * special case REVIDR_EL1 and AIDR_EL1 which are writable but
> -         * do not expose named fields. They will need to be handled
> -         * separately
> -         */
> -        if (!strcmp(sysregdesc->name, "REVIDR_EL1") ||
> -            !strcmp(sysregdesc->name, "AIDR_EL1")) {
> -            continue;
> +        if (sysregdesc->writable_mask) {
> +            aarch64_add_one_idreg_properties(obj, sysregdesc);
>          }
> -        aarch64_add_one_idreg_properties(obj, sysregdesc);
>      }
>  }
>  #endif


