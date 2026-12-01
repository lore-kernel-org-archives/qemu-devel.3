Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7618B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FjOC6P5M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYCQ8-0007x1-As; Mon, 30 Nov 2026 20:12:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYBXl-0000Pg-Ri
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:16:29 -0500
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYBXj-0007sg-OG
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:16:25 -0500
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-48e9476e26aso3897701fac.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796084177; cv=none;
 d=google.com; s=arc-20260327;
 b=QA+R1UazdTO1NBX34r13NGgIWgYRr1jxiSm9xpRvFMV1N4zMfIavk3HhZadvp86n0b
 +Vq9RbP2jQIzHom1nqOAHYPDPQDtgdBUuhU3fnX9UlQ2pwGKYF9vm0mVYhEgCIjmEPkN
 qmTfYGZtQb8aAzfA07kQxsm/76lnwEV+z8YwxjtQUrvj9H1zBDcNPKn6iLSMBw81RXup
 NnhdUIDdHm+BlFTEwm42R+xIccKxMBNLCzYq42u/UhGpbkXUYxfQpLsvZmRdXrFN7C2I
 8BVKFuXUzPihc6uWqe0G6d700W7m2Mchdix8boMQPWlPoIUNwqz7IFceyzk4KH7mwoMH
 yOZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Sxbp6VNo1xG7dW8/PdleK8dM0OhWe6w41D7M2aELcAk=;
 fh=/FJk3cE+rxb0xHmaAKteIo9MMPsxe9VhsDl0s8T9608=;
 b=i4fUG+usJBxvPlrFgS0GKhAqTvz1sps5hncC8W2/yEXDPCv4or3y8VGMv8q0pxS+9s
 TbspKKMitrFHtQUV4E5HfHWMWLMstms4/DKXP1tc5fMC0k0i6ZNSvrwq7o1x+Tqw8zoy
 A2TOq7fZhGmKjZpafNYF3rAgesqB2pXFQIllqxe5rpdW6h1yz05qUQSYgubWHaQFNgP1
 t1msKq9TfRSmRQ+IJWzMdl3Gdj6328yNv6RkZHTpDvcnu86mdOzLDv7eMTdruAd1Dx4a
 a3gEHwCSAwWy7vcSRqSYo1dVPrXi3LAuKTMdwBFxARkW7xpYPNykKMXc38TpvmhkyNe3
 +t/A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796084177; x=1796688977; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Sxbp6VNo1xG7dW8/PdleK8dM0OhWe6w41D7M2aELcAk=;
 b=FjOC6P5MIo8l1uOlEl/gE24KQ37rXoUZu2fqoGiMMZ7ZTUiaJZPIPoFnffAoP+gAqU
 2ju609E9oBCKpZju+XNPo3tl1Oaf4Ecs9a3IQhfhiGlhFvyhiEFhdRVP42VbeZICgkyM
 KQKPBjS5nfued9jbtVkLPOJ0PFr9CDRH1NcskQqC8YsUnbVzPI6UPY9QAodj+yNbKnta
 OoD+Si0iiaasXb8Tzt0g/D1YbM2s6zd5/7lKd18qOG9MuVbM7kp9mV1TFluC9qyNPD45
 C28SrgREH/jtPpM9W7Td41BCvqoLnLbO7RFJxAjKx/vAmZmVWeu3uFX7FPUVeOt5UBzL
 QJ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084177; x=1796688977;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Sxbp6VNo1xG7dW8/PdleK8dM0OhWe6w41D7M2aELcAk=;
 b=IpHZW9us+U4eNUXFwj+itZOjGAJC1Va+HKk7FGD5y9LKyBprn6DR9Z38AbxsCsJEuv
 ECQWTwAjt148E0rt39QmzsVcktEVLHUmL40rKQBxB9vQnM86R6klZwV14jG9j8gqXCpK
 eAdBye7CeB5CgnXUybPGhQm2L8UuuN1lFHp3EaNIt7pxUaAwCz+M60SaZZCjV5oQIh5/
 PU5V9fFiHMlIChYxeSDRtuRUiIpirrvba6e8UGsl6lWpYN20qiS6FcIngutvKdrrlLdw
 s0Z/UDO2X+wxFAfbrMumM+ow4jZPkye8Qt4F7ji6JCVkyB5ymBjtbarix5moZjuOlTeD
 eoqA==
X-Gm-Message-State: APuU4Z9uxNxN8QvEs9eDZHq+Z7/ch3nhNp147mJp9zZYhULuJW3MmCe6
 pwl9AbCzRRdGqlAcQhSXG8UPTbbllVu7mCLYQE9vPGQeWOZnoT45fw+/dEGC0vcwqbP9V3XwuXV
 JvUdvq8Ecd+tqpsSSnVNnc7IujMdCM+qMc+gf8qsmTg==
X-Gm-Gg: AZFdTZfEFdF8UqR4vU1wwfXJD499pPu1jNLvNswbqQG8XkC93x4xuHDr/h7Cf2eLwk5
 3ZHoArkCyB3RlaQS0KPzNfG3Fjq7h2yZL7uLoWJk/2STV1hZELHyKIUHPhJgIOqflLXkKL8GMBm
 3zr8FnSp0kkyy7Z1NV9xJbsjujxJy3ugg7j1AFsGi9U2mGGfVxS7ZMR/w2gocGyxK1dJB4/Z/00
 jecJWgYjlo50asGnu1il6J3qUVc2I3KyysakhM+vlfALAQ/o166Xou80ZJBDqKdEZBwELBUcz6i
 D1kBZt9ol2dOYHA8aXlfyMND/vh3/yO+l6ktAoq0Me0kAxOYQoN8K/lqrGhc5eYUaoBlGmitgFJ
 oTkRMCkuifKtvJZDR1hQJ/H0dBJ4pyuulA3iUeZEl6Gdn7V8Eq9qxTN3xWhMXEdrPHyDFIF/8So
 Ar619/cuCVDSJbApCwTqbTaErmcml9E/U9
X-Received: by 2002:a05:6808:4f48:b0:573:6ee8:2399 with SMTP id
 5614622812f47-57a0a211c71mr37749494b6e.19.1796084176029; Mon, 30 Nov 2026
 16:16:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
 <20261201000426.84449-12-mohamed@unpredictable.fr>
In-Reply-To: <20261201000426.84449-12-mohamed@unpredictable.fr>
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Date: Tue, 1 Dec 2026 01:16:03 +0100
X-Gm-Features: Aa3M54pHUq0MfTgbkmNglWtYcKMz5Br7wOkFy3l0H6o0xIYEUnT6ktI5DsgnOjw
Message-ID: <CANB4M1jBdMmihfYgw7gCGtHoXAFTM2K4WkbX6oCnuvQRW8hW6w@mail.gmail.com>
Subject: Re: [RFC PATCH 11/11] target/arm: cpu64: add FAT architecture
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000004c9fe40661876f67"
Received-SPF: pass client-ip=2001:4860:4864:20::2e;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-oa1-x2e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 20:12:32 -0500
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004c9fe40661876f67
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 01:04, Mohamed Mediouni <mohamed@unpredictable.fr>
wrote:

> From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>
> ARMvFAT contains features that are documented in the XML of Exploration
> Tools,
> but are not in the Arm ARM.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  target/arm/internals.h |  1 +
>  target/arm/tcg/cpu64.c | 21 +++++++++++++++++++++
>  2 files changed, 22 insertions(+)
>
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 033d6d66da..0c770f7ecb 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1817,6 +1817,7 @@ void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error
> **errp);
>  void aarch64_cpu_lpa2_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_max_v8_tcg_initfn(Object *obj);
>  void aarch64_max_v9_tcg_initfn(Object *obj);
> +void aarch64_max_fat_tcg_initfn(Object *obj);
>  void aarch64_add_pauth_properties(Object *obj);
>  void aarch64_add_sve_properties(Object *obj);
>  void aarch64_add_sme_properties(Object *obj);
> diff --git a/target/arm/tcg/cpu64.c b/target/arm/tcg/cpu64.c
> index e46cdd3167..3c23e63ed9 100644
> --- a/target/arm/tcg/cpu64.c
> +++ b/target/arm/tcg/cpu64.c
> @@ -1536,6 +1536,26 @@ void aarch64_max_v9_tcg_initfn(Object *obj)
>                          cpu_max_set_l0gptsz, NULL, NULL);
>  }
>
> +/*
> + * -cpu x-max-fat: an ARMvFAT CPU with as many features enabled as
> + * our emulation supports.
> + *
> + * The FAT version may be reused for other architectures. This is
> + * not a stable target.
> + */
> +void aarch64_max_fat_tcg_initfn(Object *obj)
> +{
> +    ARMCPU *cpu = ARM_CPU(obj);
> +    ARMISARegisters *isar = &cpu->isar;
> +    uint64_t t;
> +
> +    aarch64_max_v9_tcg_initfn(obj);
> +
> +    t = GET_IDREG(isar, ID_AA64PFR1);
> +    t = FIELD_DP64(t, ID_AA64PFR1, BT, 2); /* FEAT_BTIE */
> +    SET_IDREG(isar, ID_AA64PFR0, t);
>

Oops,  to read ID_AA64PFR1 here.

+}
> +
>  static const ARMCPUInfo aarch64_cpus[] = {
>      { .name = "cortex-a35",         .initfn = aarch64_a35_initfn },
>      { .name = "cortex-a55",         .initfn = aarch64_a55_initfn },
> @@ -1552,6 +1572,7 @@ static const ARMCPUInfo aarch64_cpus[] = {
>      { .name = "neoverse-v1",        .initfn = aarch64_neoverse_v1_initfn
> },
>      { .name = "neoverse-n2",        .initfn = aarch64_neoverse_n2_initfn
> },
>      { .name = "max-v9",             .initfn = aarch64_max_v9_tcg_initfn },
> +    { .name = "x-max-fat",             .initfn =
> aarch64_max_fat_tcg_initfn },
>  };
>
>  static void aarch64_cpu_register_types(void)
> --
> 2.54.0 (Apple Git-157)
>
>

--0000000000004c9fe40661876f67
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, 1 Dec 2=
026 at 01:04, Mohamed Mediouni &lt;<a href=3D"mailto:mohamed@unpredictable.=
fr">mohamed@unpredictable.fr</a>&gt; wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">From: Mohamed Mediouni &lt;<a href=3D"mailto:mo=
hamed.mediouni@linaro.org" target=3D"_blank">mohamed.mediouni@linaro.org</a=
>&gt;<br>
<br>
ARMvFAT contains features that are documented in the XML of Exploration Too=
ls,<br>
but are not in the Arm ARM.<br>
<br>
Signed-off-by: Mohamed Mediouni &lt;<a href=3D"mailto:mohamed.mediouni@lina=
ro.org" target=3D"_blank">mohamed.mediouni@linaro.org</a>&gt;<br>
---<br>
=C2=A0target/arm/internals.h |=C2=A0 1 +<br>
=C2=A0target/arm/tcg/cpu64.c | 21 +++++++++++++++++++++<br>
=C2=A02 files changed, 22 insertions(+)<br>
<br>
diff --git a/target/arm/internals.h b/target/arm/internals.h<br>
index 033d6d66da..0c770f7ecb 100644<br>
--- a/target/arm/internals.h<br>
+++ b/target/arm/internals.h<br>
@@ -1817,6 +1817,7 @@ void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **=
errp);<br>
=C2=A0void aarch64_cpu_lpa2_finalize(ARMCPU *cpu, Error **errp);<br>
=C2=A0void aarch64_max_v8_tcg_initfn(Object *obj);<br>
=C2=A0void aarch64_max_v9_tcg_initfn(Object *obj);<br>
+void aarch64_max_fat_tcg_initfn(Object *obj);<br>
=C2=A0void aarch64_add_pauth_properties(Object *obj);<br>
=C2=A0void aarch64_add_sve_properties(Object *obj);<br>
=C2=A0void aarch64_add_sme_properties(Object *obj);<br>
diff --git a/target/arm/tcg/cpu64.c b/target/arm/tcg/cpu64.c<br>
index e46cdd3167..3c23e63ed9 100644<br>
--- a/target/arm/tcg/cpu64.c<br>
+++ b/target/arm/tcg/cpu64.c<br>
@@ -1536,6 +1536,26 @@ void aarch64_max_v9_tcg_initfn(Object *obj)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0cpu_max_set_l0gptsz, NULL, NULL);<br>
=C2=A0}<br>
<br>
+/*<br>
+ * -cpu x-max-fat: an ARMvFAT CPU with as many features enabled as<br>
+ * our emulation supports.<br>
+ *<br>
+ * The FAT version may be reused for other architectures. This is<br>
+ * not a stable target.<br>
+ */<br>
+void aarch64_max_fat_tcg_initfn(Object *obj)<br>
+{<br>
+=C2=A0 =C2=A0 ARMCPU *cpu =3D ARM_CPU(obj);<br>
+=C2=A0 =C2=A0 ARMISARegisters *isar =3D &amp;cpu-&gt;isar;<br>
+=C2=A0 =C2=A0 uint64_t t;<br>
+<br>
+=C2=A0 =C2=A0 aarch64_max_v9_tcg_initfn(obj);<br>
+<br>
+=C2=A0 =C2=A0 t =3D GET_IDREG(isar, ID_AA64PFR1);<br>
+=C2=A0 =C2=A0 t =3D FIELD_DP64(t, ID_AA64PFR1, BT, 2); /* FEAT_BTIE */<br>
+=C2=A0 =C2=A0 SET_IDREG(isar, ID_AA64PFR0, t);<br></blockquote><div><br></=
div><div>Oops, =C2=A0to read ID_AA64PFR1 here.</div><div><br></div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">
+}<br>
+<br>
=C2=A0static const ARMCPUInfo aarch64_cpus[] =3D {<br>
=C2=A0 =C2=A0 =C2=A0{ .name =3D &quot;cortex-a35&quot;,=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0.initfn =3D aarch64_a35_initfn },<br>
=C2=A0 =C2=A0 =C2=A0{ .name =3D &quot;cortex-a55&quot;,=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0.initfn =3D aarch64_a55_initfn },<br>
@@ -1552,6 +1572,7 @@ static const ARMCPUInfo aarch64_cpus[] =3D {<br>
=C2=A0 =C2=A0 =C2=A0{ .name =3D &quot;neoverse-v1&quot;,=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 .initfn =3D aarch64_neoverse_v1_initfn },<br>
=C2=A0 =C2=A0 =C2=A0{ .name =3D &quot;neoverse-n2&quot;,=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 .initfn =3D aarch64_neoverse_n2_initfn },<br>
=C2=A0 =C2=A0 =C2=A0{ .name =3D &quot;max-v9&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0.initfn =3D aarch64_max_v9_tcg_initfn },<br>
+=C2=A0 =C2=A0 { .name =3D &quot;x-max-fat&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0.initfn =3D aarch64_max_fat_tcg_initfn },<br>
=C2=A0};<br>
<br>
=C2=A0static void aarch64_cpu_register_types(void)<br>
-- <br>
2.54.0 (Apple Git-157)<br>
<br>
</blockquote></div></div>

--0000000000004c9fe40661876f67--

