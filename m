Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FF4606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dPn6k13u;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UbbG/NJZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrnw-00058o-HP; Wed, 16 Dec 2026 11:24:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdrnt-00054w-Qi
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:24:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdrnr-0002WL-EI
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:24:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797438270;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
 b=dPn6k13uqVqBkNZw4r8ZnzX96onypz8C+cQWxTGN/j77cdctv0twtuFt376ifWTtksQcNQ
 +mDVGl9/NQCvZA4jXvDkNy67pd+hmDj+1oFLzbAAAatY8EUY6FHW73OcXMigHpE9eaCDs2
 u8zexhh0/7xWMQUEmK2/+3gJHFo9whs=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-76-qCJZ6QswOzKobZ0L7zvAzw-1; Wed, 16 Dec 2026 16:24:28 +0000
X-MC-Unique: qCJZ6QswOzKobZ0L7zvAzw-1
X-Mimecast-MFC-AGG-ID: qCJZ6QswOzKobZ0L7zvAzw_1797438267
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc2ca01c9dso16080035e9.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 08:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797438267; x=1798043067; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
 b=UbbG/NJZuDcJskVa5fwCpwTSJqpkObbie7WcgJMVQelIRQEcWsExUVLiJW8/+EL5+L
 +9aPczbSxmc15LCuo+AYNBE79h6EfdOIe/2ieAci7baVuJA92iCo1XvqLdZOp9oQdIlu
 RbmKgD30WJgc3q74QiWzWYy5imFhjqcjdp5c7BpAHgkEQiCco3hp0R4HymsuVhiLoHrR
 IAUV9ZpsoCIgpoDe9I7ghucyZFfb6nr0kRYrp7LJvN8jPFoTnBY6Ig9GGHri4YqZ6PFV
 xFMXdLR55cD8fZAw5SzSTesxxhDDitvFaVJN+3T4H5mepjVuIUem/4zUZHmbBg/L7gnb
 5B9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797438267; x=1798043067;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
 b=rpnBpRMTiVpnBxSXaeVgT8/6vkLtIquhMSx6F6SVVGH6+e+BlNqt81mfR9T8PjjZGd
 0YmyMhoTHxNk+XQAMnwU2s/5J0K2BpwxwF+1QpHbX41xeRwnaUNJz9hrse7voYlUNAeI
 5b+MKas4xbmoOzQqFeT0bUs22mdaVF0jBcjvJeKWrvZnmNtXvu2m8yIF+bsv4PcK4b1C
 mLTc1pPOno+0mYSfcHfVc2pI4hKY3TO+kD6S8RH4gIJEgP5tn3+rHa0m/RkfTed1kK6O
 TQExk8yovJPcF56ZP1ACJpoe0jifZc/QIlag8elZh20gOzS8mMsI2A2WG2+R/2T1zu2v
 dlgg==
X-Forwarded-Encrypted: i=1;
 AL+hErFEkS4lYjYgTQ7aP/uRc8Nw+ncnDrm7TNm10w0ATYLGksDEFm5xwhFiU8U6BVmPTZviSbBmRczjnZsH@nongnu.org
X-Gm-Message-State: AB4q+uF/fnBo5qaDTefc9thtTLImjSS3AGx9/UrELhUUCDIyxVs7945o
 iGtRDLvb5ikRFDfPxYF3PZaWagtIzVM7mreli63nDHDYP9FHvlZj5I+uhQrJNZ43EdxD0YHS7zK
 xGSIMameelpJ1H2ElOydyLVRlFKRwKGfKSGH8pWNpudKvTxN0gGsue+zX
X-Gm-Gg: AZFdTZc5TnljOMdAoRt1opP6GR9hvdP3MJ8QH01TM04k+WGwXouq5YC3SSwBuAgIIL1
 QZSpSG0yxrltUnTQAsN707KPAdFuagICV2fZXUzokkNWwF0h9VkSqXeNjGWAEzlKyu9SkVWU4dF
 6Bytadmqj1ZlYDJJ3TP2A4xDz9MrkqqpwGAxsHNgfXxHVD/SMHYFhX4GQiHy85jaHr6d3kn3X3g
 pKpYkX9fviWvxTMYmz4MiK+rAbs6UcblsJvTVVoRgKj+j8Mnp55g6bgB2GyPiJdTqn1xJiO+gU1
 74BmaYmC+LIHOxPb+ohMddXmp/F7xVyD89gFQYItAFKOSxqNTfdgSlBRnQLcjCTMHb+KtlMtOqB
 dx5TJynaqL11j1TmoBVF/5gVmsGbG7uIMD3py/GHCjh3DQXwsGgSALssYyCzgaR4uGK7U/+f+it
 iCAwW3APga3N/0gbwfiDELvEKMeno=
X-Received: by 2002:a05:600c:2348:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bd936a9f62mr45632845e9.12.1797438266581; 
 Wed, 16 Dec 2026 08:24:26 -0800 (PST)
X-Received: by 2002:a05:600c:2348:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bd936a9f62mr45632165e9.12.1797438265881; 
 Wed, 16 Dec 2026 08:24:25 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93498e43sm50839395e9.4.2026.12.16.08.24.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 08:24:25 -0800 (PST)
Message-ID: <c6845f4c-4bbe-4e0f-8cea-71356374ebdf@redhat.com>
Date: Wed, 16 Dec 2026 17:24:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 08/21] target/arm: introduce named CPU model
 infrastructure
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-9-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-9-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add scaffolding for named CPU models on Arm64 on top of the property
> layer. A model is a list of (property, value) overrides plus an
> optional parent; a child inherits its parent's property values and may
> override them.
> 
> Properties can either be of uint64_t type or bool type. bool properties
> are required to set SVE Vector lengths for the models.
I understand below that you may have other legacy composite props inherited from machine settings. That would deserve clarification I think.

> 
> Instance init steps:
>     - host feature discovery.
>     - install SYSREG_ props
>     - reset ID regs to consistent, mostly zeroed out view.
not only, lowest arch enum value can be used too.

>     - install sveNNNN properties
At this stage of the reading I fail to understand why the sveNNNN need to be special cased

>     - walk the parent chain root-first and apply each level's
>       properties.
> 
> This assumes that each property is idempotent.
> 
> named CPU models and legacy properties:
> 
> `pauth` and `sve` is intentionally not installed because the model's ID
> register view is authoritative and can be configured through SYSREG_
> properties. sveNNNN (vector lengths) are installed for named CPU models
> as there is not SYSREG_ alternative, same with aarch64 property.
Here is the justification. Should be at the top. Also give a top level view of props available for those named vcpu models.

Given we are obliged to keep using some legacy composite options (when we cannot do otherwise), ie. sveNNNN, aarch64, I wonder why we cannot also rely on old legacy composite options for pauth or sve for instance.

> 
> The machine properties (mte, virtualization) are still installed, but
> user must proved consistent SYSREG_ prop overrides when using those.
user SYSREG settings are checked to be consistent with them?

> 
> For example,
>     -machine virtualization=on -cpu named-model,SYSREG_.._NV=1, (and
>     other KVM's limit_nv_id_reg() overrides)
> 
> No models are defined yet.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ----------------
> Changes from v4 -> v5:
> - Accommodated Eric's reviews.
>     - added kvm_arm_set_cpreg_mig_tolerances();
> - Now, works on top of hashtable based SYSREG_ props.
> - properly set error in host_cpu_probe_err to report named CPU models
>   init errors.
> ---
>  target/arm/cpu-models.c | 226 ++++++++++++++++++++++++++++++++++++++++
>  target/arm/cpu-models.h |  36 +++++++
>  target/arm/cpu64.c      |   4 +-
>  target/arm/internals.h  |   2 +
>  target/arm/meson.build  |   1 +
>  5 files changed, 267 insertions(+), 2 deletions(-)
>  create mode 100644 target/arm/cpu-models.c
>  create mode 100644 target/arm/cpu-models.h
> 
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> new file mode 100644
> index 0000000000..243efd079f
> --- /dev/null
> +++ b/target/arm/cpu-models.c
> @@ -0,0 +1,226 @@
> +/*
> + * ARM named CPU models.
> + *
> + * Each model is defined as an array of MODEL_PROP macros, listing only
> + * the properties that DIFFER from the parent model.
> + *
> + * Initialization starts with a zeroed idregs[] array.
not fully correct. If arch enum values exist, the lowest one is used

> + *
> + * During initialization, the parent chain is walked root-first and every
> + * level's properties are applied via QOM, so the leaf's values naturally
> + * override its ancestors.
> + *
> + * Assumptions:
> + *     - All named CPU model properties are idempotent.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/error-report.h"
> +#include "system/kvm.h"
> +#include "cpu.h"
> +#include "internals.h"
> +#include "kvm_arm.h"
> +#include "cpu-idregs.h"
> +#include "cpu-models.h"
> +
> +#define MODEL_PROP_FIELD_STR  str
> +#define MODEL_PROP_FIELD_BOOL b
> +#define MODEL_PROP_FIELD_NUM  num
> +
> +#define MODEL_PROP(_name, _type, _value) \
> +    { .name = (_name), .type = ARM_MODEL_PROP_##_type, \
> +      .u.MODEL_PROP_FIELD_##_type = (_value) }
> +
> +#define MODEL_PROP_END  { .name = NULL }
> +
> +/* Maximum inheritance depth for named CPU models. */
> +#define ARM_NAMED_CPU_MODEL_MAX_DEPTH 16
> +
> +static const ArmNamedCpuModel arm_cpu_models[] = {
> +    {NULL, NULL, NULL}
> +};
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name)
> +{
> +    for (size_t i = 0; i < ARRAY_SIZE(arm_cpu_models); i++) {
> +        if (!arm_cpu_models[i].name) {
> +            break;
> +        }
> +
> +        if (g_str_equal(arm_cpu_models[i].name, name)) {
> +            return &arm_cpu_models[i];
> +        }
> +    }
> +    return NULL;
> +}
> +
> +void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
> +                           Error **errp)
> +{
> +    const ArmModelPropValue *pv;
> +    ERRP_GUARD();
> +
> +    for (pv = props; pv->name; pv++) {
> +        switch (pv->type) {
> +        case ARM_MODEL_PROP_BOOL:
> +            object_property_set_bool(obj, pv->name, pv->u.b, errp);
> +            break;
> +        case ARM_MODEL_PROP_NUM:
> +            object_property_set_uint(obj, pv->name, pv->u.num, errp);
> +            break;
> +        default:
> +            g_assert_not_reached();
> +        }
> +
> +        if (*errp) {
> +            error_prepend(errp, "property '%s': ", pv->name);
> +            return;
> +        }
> +    }
> +}
> +
> +void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
> +                             Error **errp)
> +{
> +    const ArmNamedCpuModel *cur, *parent;
> +    /*
> +     * Parent chain collected leaf-first:
> +     *   chain[0]         = the child model being realized
> +     *   chain[1..]       = parents it derives from (increasing ancestry)
> +     *   chain[depth - 1] = root ancestor
> +     *
> +     * Properties are applied root-first below so leaf values override
> +     * ancestors.
> +     */
> +    const ArmNamedCpuModel *chain[ARM_NAMED_CPU_MODEL_MAX_DEPTH];
> +    size_t depth = 0;
> +
> +    for (cur = model; cur; ) {
> +        if (depth >= ARRAY_SIZE(chain)) {
> +            error_setg(errp, "model '%s': parent chain too deep", model->name);
> +            return;
> +        }
> +        chain[depth++] = cur;
> +
> +        if (!cur->parent) {
> +            break;
> +        }
> +        parent = arm_find_model(cur->parent);
> +        g_assert(parent);
> +        cur = parent;
> +    }
> +
> +    while (depth--) {
> +        arm_apply_model_props(obj, chain[depth]->props, errp);
> +        if (*errp) {
> +            return;
> +        }
> +    }
> +}
> +
> +static void reset_idregs_props(ARMCPU *cpu)
> +{
> +    Object *obj = OBJECT(cpu);
> +    ObjectProperty *prop;
> +    ObjectPropertyIterator iter;
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        const char *name = prop->name;
> +        ARM64SysRegField *field = prop->opaque;
> +        uint64_t reset_value = 0;
> +
> +        if (!g_str_has_prefix(name, "SYSREG_")) {
> +            continue;
> +        }
> +
> +        g_assert(field);
> +
> +        if (field->arch_value_ranges) {
> +            /*
> +             * Pick any architecturally valid value; the named CPU model
> +             * will override every non-zero default.
> +             */
> +            reset_value = field->arch_value_ranges[0].lo;
> +        }
> +        object_property_set_uint(obj, name, reset_value, &error_abort);
> +    }
> +}
> +
> +
> +static void arm_named_cpu_initfn(Object *obj)
> +{
> +    ARMCPU *cpu = ARM_CPU(obj);
> +    Error *err = NULL;
> +    ARMCPUClass *acc = ARM_CPU_GET_CLASS(obj);
> +    const ArmNamedCpuModel *model = arm_find_model(acc->info->name);
> +
> +    if (!model) {
> +        error_setg(&err, "'%s' CPU model entry not found",
> +                   acc->info->name);
> +        goto out;
> +    }
> +
> +    if (!kvm_enabled()) {
> +        error_setg(&err, "'%s' CPU model requires KVM (-accel kvm)",
> +                   acc->info->name);
> +        goto out;
> +    }
> +
> +    kvm_arm_set_cpu_features_from_host(cpu);
> +    if (!arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
> +        error_setg(&err, "'%s' CPU model requires AArch64 host",
> +                   acc->info->name);
> +        goto out;
> +    }
> +
> +    kvm_arm_set_cpreg_mig_tolerances(cpu);
> +
> +    /* 1.a Add all ID reg properties */
> +    aarch64_add_idreg_properties(obj);
> +
> +    /* 1.b Reset ID regs */
> +    reset_idregs_props(cpu);
> +
> +    /* 2. Add sveNNNN properties */
> +    aarch64_add_sve_properties(obj);
> +    object_property_del(obj, "sve"); /* Don't need the 'sve' prop */
ouch. That's unusual. I guess this will be frown upon.
Should we avoid the registration of this prop in case of named vcpu model instead?

> +
> +    /* 3. Realize the model chain. */
> +    arm_realize_model_chain(obj, model, &err);
> +
> +out:
> +    if (err) {
> +        /* properly report error at realize time. */
> +        error_propagate(&cpu->host_cpu_probe_err, err);
> +    }
> +
> +    return;
> +
> +}
> +
> +void arm_register_named_cpu_models(void)
> +{
> +    static ARMCPUInfo *arm_named_cpu_infos;
> +    size_t i, n = ARRAY_SIZE(arm_cpu_models);
> +
> +    if (!n) {
> +        return;
> +    }
> +
> +    arm_named_cpu_infos = g_new0(ARMCPUInfo, n);
> +    for (i = 0; i < n; i++) {
> +        if (!arm_cpu_models[i].name) {
> +            break;
> +        }
> +
> +        arm_named_cpu_infos[i].name = arm_cpu_models[i].name;
> +        arm_named_cpu_infos[i].initfn = arm_named_cpu_initfn;
> +        arm_cpu_register(&arm_named_cpu_infos[i]);
> +    }
> +}
> +
> +type_init(arm_register_named_cpu_models)
> diff --git a/target/arm/cpu-models.h b/target/arm/cpu-models.h
> new file mode 100644
> index 0000000000..144778744e
> --- /dev/null
> +++ b/target/arm/cpu-models.h
> @@ -0,0 +1,36 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef ARM_CPU_MODELS_H
> +#define ARM_CPU_MODELS_H
> +
> +#include "qapi/error.h"
> +#include "qom/object.h"
> +
> +typedef enum ArmModelPropType {
> +    ARM_MODEL_PROP_BOOL,
> +    ARM_MODEL_PROP_NUM,
> +} ArmModelPropType;
> +
> +typedef struct ArmModelPropValue {
> +    const char *name;
> +    ArmModelPropType type;
> +    union {
> +        bool b;
Still a bit of mystery to me why we can't use uint64_t props everywhere?

> +        uint64_t num;
> +    } u;
> +} ArmModelPropValue;
> +
> +typedef struct ArmNamedCpuModel {
> +    const char *name;
> +    const char *parent;
> +    const ArmModelPropValue *props;
> +} ArmNamedCpuModel;
> +
> +void arm_register_named_cpu_models(void);
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name);
> +void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
> +                           Error **errp);
> +void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
> +                             Error **errp);
> +
> +#endif /* ARM_CPU_MODELS_H */
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index b473b0fe9e..ee29d94dba 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -771,7 +771,7 @@ static void aarch64_a53_initfn(Object *obj)
>  }
>  
>  #if defined(CONFIG_KVM)
> -static void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
> +void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
>  {
>      /*
>       * Registers that may be in the incoming stream and not exposed
> @@ -1201,7 +1201,7 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>   *
>   * @cpu: cpu the properties are attached to
>   */
> -static void aarch64_add_idreg_properties(Object *obj)
> +void aarch64_add_idreg_properties(Object *obj)
>  {
>      for (int i = 0; i < NUM_ID_IDX; i++) {
>          ARM64SysReg *sysregdesc = &arm64_id_regs[i];
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 6551e5b6d7..6bc2e5c35b 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1811,6 +1811,7 @@ int aarch64_gdb_get_tag_ctl_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tag_ctl_reg(CPUState *cs, uint8_t *buf, int reg);
>  int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
> +void aarch64_add_idreg_properties(Object *obj);
>  void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
> @@ -1822,6 +1823,7 @@ void aarch64_add_pauth_properties(Object *obj);
>  void aarch64_add_sve_properties(Object *obj);
>  void aarch64_add_sme_properties(Object *obj);
>  void aarch64_aa32_a57_init(ARMCPU *cpu, bool aa64_enabled);
> +void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu);
>  void aarch64_host_initfn(Object *obj);
>  
>  /* Return true if the gdbstub is presenting an AArch64 CPU */
> diff --git a/target/arm/meson.build b/target/arm/meson.build
> index 384d90c530..dd28146c52 100644
> --- a/target/arm/meson.build
> +++ b/target/arm/meson.build
> @@ -32,6 +32,7 @@ arm_common_system_ss.add(files(
>    'arm-qmp-cmds.c',
>    'cpu-idregs.c',
>  ))
> +arm_system_ss.add(when: 'TARGET_AARCH64', if_true: files('cpu-models.c'))
>  arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
>  arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
>  
Thanks

Eric

