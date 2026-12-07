Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCD7606A33D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y6Yv+747
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaaiB-0006Au-81; Mon, 07 Dec 2026 10:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaai8-0006Ac-DA
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:33:04 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaai5-0001VV-3m
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:33:02 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b32daac9d7so22874207b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:33:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657580; cv=none;
 d=google.com; s=arc-20260327;
 b=s4+GnWKlN9dnT0BwKOw8wyHcvoBjFypSlTrk2zd+PKD1uj1zq0v6GJ5Mn25gfHMhR6
 9BTlgiJ6bWo9iHiG34Ag9nrKevQ+cy3HTO4oxaEwmg3QpeoRcdS9J1GB9e5YOe+WB1JI
 A/uf6oMJETBln73cEAf0MAW7cmFOh+lk6m5ygD2J83ewATr+HXaOBjG1AjdtYhRMCM+s
 8hber4sgPS93WDdq0g7zDfrH3PcOUr177nUniekgzzuRFmJMo2U4G/KM3ZH5cjbPxidr
 +vuusWD7MmBvakmy7Zv9JCX1jXbTrSgyCY+mSYV1lErLu9Ahs+Cp4ZpyrljBjyjNFLQa
 64Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=KG5iU6vPoiFk956He6GgJHS10j2Yl19WjzM5qsQs9ek=;
 fh=zze0eabEBVLvNEF16EGLeRfjrqzkjC5e2nYUBcki3g0=;
 b=pMRtIgih4RyTRhDOkWUv1+NC58SuIN9Z6bkcThyL1ejuLy2zV34TuFl/Bd4P3uSerD
 NyYWeq/uD08Uj4miy6tSCqQ8m8gJSRXYgchqazDXdgJTOl8PCiwHrWiNapUCZ1vxZehi
 w0PFm2eL2xwDE9wfBBj4qsDhSeDDIsldfaRintq1lETdnup7vL/oc4NiVdX6HCXza5VV
 NUKrVM1xY23DFRwacNJIV6ffUoBaoKU9/gqCQzCCuDNau5HD7B2FDlCUTZgbfwzYsb02
 L7COFhg25lh6BMrUDURoVdVDvjoRwig4YSewgnFtYoN/Kq8M3OcdcDs3KXeL1WiGbHYc
 wrrw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657580; x=1797262380; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KG5iU6vPoiFk956He6GgJHS10j2Yl19WjzM5qsQs9ek=;
 b=y6Yv+747f5bih98Gb5q80RqXpolwEpLwDbuD5zdcqQaXHPPB1OCJb8l+HLbO6w1oW2
 yutn4bbMFnHCfibtp1J7PF8rCg8K9fi9fFJA6igh+HFXR3RxeKf9GNvXUWaTVxPC4EtY
 StFAeYuGb1klS4Ue6uobUnbPHx9q/dEBIQViwzhFRBq/0+Y9sUDshgLCPN8h0N7X+cLT
 33dhP3QkY7lbBYvTuzpO/xw9L2tB3KotZ2YmUtJkQdv1HBMv+5/AZBa2Lg636JcId6Mh
 0HedCjeaOzuIMg7ZRC1ze7+OxRHm6lSNSX6tlYH5FAgkstELWB5OtbJZ8CEcS+MfMdQV
 KOWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657580; x=1797262380;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KG5iU6vPoiFk956He6GgJHS10j2Yl19WjzM5qsQs9ek=;
 b=LXdEjfpvFvdu67qoZ5gOV872XgAd/9ARi5KIKVrWJx/Q7YGa3PPxW6NQv7gjSVQAVF
 iaUC/QIYKINhhgHrlfBDgOQjykrJA9hY8Z7C7Fy95usHXF8ta1XS1ovaq6WldmX1AOdy
 Zi9dakSeWDhQlpaNsU4Rfmyvct5pEr1dlGxzUUYrY1drvFuylT0qEwWdqRslqfrKW5c2
 ZLhED0PZ5zRxnclynoVuxU9ZOmfmaFEfcFVkIQYv9gHnr0jfqG/pD4dyyfGJs4dy/g9o
 8mgYvlOSvut/pkllqbo2R8gT1l7YcWZBpDI6MKSvfehgkHfpXVLRWJ0Wf/kO+0/6X93C
 rX6Q==
X-Gm-Message-State: AB4q+uGdJBMX9toGKaydctH8FhIH90Dc5BzMWR0ocwkx9MyoIiZAXGVL
 E1e2DgI8ibggdg2Mrj+QtRkJKclup33S7Auz0NvUD5NYJOfjj2xNOMI9bw8gIpeEcv7Pvc2S21T
 JmmByxClUKrQk8wkfXRhk/Xnr5pU4bPdE1AUI5HAINfclazjPo5oz
X-Gm-Gg: AZFdTZfPPM6xnIoXDmcZJMVs8Aq3B/IXaSca2qulYGvdhityLFrLzOaDrtAeB86WL4m
 VlUxTKQ0RT7jfdAk1+8AL+kJ/NcVFU62mY314exVn0vQTg0SSUp1ONa1As0mOkbeHiZ84yVLMns
 nwmX40/BYc7exZU6n8s0pbtcB57NVUDe+I6t/KcL52IEum8/12410+9fJ2ytWQrvl+0VOtEhNxb
 oX+lcbpb4DCvccafL6KIBhi3tikuZC9LUBCAlxO8P6WZw+Q2UjhnDjWPJoLCKtUo9xl/5xTl4U1
 v3FDYx1pz28l/OfuGlVwohRO5v2itk9oWe1N0sfCmf9f3uKiKOa1BkTwBRWQ/f4hWjfFoQ/Xn/q
 n4OLe+Xmj3hJEC0vgZIaQi6E403RlxE5vdJDYi/9DDM2pP/yIR1PU0vjB0SxH3AsB7KHdco410v
 skZPjj05cJXpj5bnqulClgUg==
X-Received: by 2002:a05:690c:4806:b0:87e:645c:182b with SMTP id
 00721157ae682-8b660d973c6mr41531127b3.26.1796657579854; Mon, 07 Dec 2026
 07:32:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106170158.3858169-1-peter.maydell@linaro.org>
In-Reply-To: <20261106170158.3858169-1-peter.maydell@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:32:48 +0000
X-Gm-Features: Aa3M54rFckI0sNyAvVPQ0UXU-rqhpbbO6EjyD-WJnGBSs_W3e2P4566zIjSg0po
Message-ID: <CAFEAcA_D4g=GOWq6cRp_0PtK2WS0+Mkee6X1LDGJFq0N0fKpYQ@mail.gmail.com>
Subject: Re: [PATCH v2 for-11.2] docs/devel/testing: iotests check script
 should be run via 'run'
To: qemu-devel@nongnu.org
Cc: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 6 Nov 2026 at 17:02, Peter Maydell <peter.maydell@linaro.org> wrote:
>
> The iotests section of the testing documentation suggests directly
> running the "./check" script.  However if you do this then the
> script complains:
>
> WARNING: iotests is being run from outside of the configure-time python virtual environment
> [...]
> Please use the meson run script:
>         /home/pm215/qemu/build/x86-tgt-san-dbg/run ./check
>
> Update the documentation to match this.  While we are here,
> standardize on "run from the root of the build tree", which is how we
> generally document running things under "run" (e.g.  the functional
> tests), since the iotests don't have a dependency on their current
> working directory.
>
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>

This didn't make it into 11.2, but as it was reviewed I have
queued it into target-arm.next for 12.0 (with the typo that
Eric pointed out fixed).

thanks
-- PMM

