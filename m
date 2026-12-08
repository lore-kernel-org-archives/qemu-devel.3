Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EC5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R7pjjP8s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xavfr-0002UT-Dt; Tue, 08 Dec 2026 08:56:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xavfn-0002Sr-SC
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:56:05 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xavfm-0000mv-97
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:56:03 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso4123625e9.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 05:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796738160; x=1797342960; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2o0Jbhf/3rIg5J+JTDk9iDmwRPE+GuON7gRtDOD7iOQ=;
 b=R7pjjP8skHJAa08yYTOI6BCVTf1xM3piZfHIsKNsDNOVsYY2Pkw57Say87M09ChEXQ
 OY6PafYTuD3xSgCRpYgp3OomgxuIrvCaTNqQh2DkFnyjeMNfe2nTbwmiPVb9KPcLOvAL
 lwMvoiaAuUAt5YvdvqZIrkBBGWuGzS5SkTDMGuvlAd4+nj9IjuobrWjpAwSpGpzVmjIO
 aA5Aly8k8uViytmuU9HcL7iaXjECa2E7W4b3sFkuLgB93gPA5e/IFUSQXjh+ZGYyEeXN
 tWqimu92AOn2LgAyRxeDEZrM2NSJA+113fzdFpPHZ1rn4Pq01pa1rAUcBT60bQcU/KHN
 AE/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796738160; x=1797342960;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2o0Jbhf/3rIg5J+JTDk9iDmwRPE+GuON7gRtDOD7iOQ=;
 b=HqEsNDFK03Dwr4aMuaXeuSny2dNL1ebf817q1xHSEOhyZ+3PKPBD3xiBCxQZeeWMgR
 0wDgVJvbjnDmcTRJ/LoChWHE0rHB2jc2RfTR2cdRo3uWOt/DdMCcSQh+dev9VyDbMwDe
 nPQiopvYVZT37HjYy6CQBznbfGrLKF4WafN9kjqN2Sa1xSPQFstDLGVXPu0XcP9l7Fmf
 rzD5h3Z1sYayf2GSE1lU79vxSiQQQr+WEu3BJlyBtSQTDOym3iYbMZx9HWatLiu8vcmL
 jSiK//1UC7FGSOO3RG+qbg6nSJUSjCe+oa3Qflk6Q7xEDwl/8YKh4B+m1q70kCUUKOlK
 YwYw==
X-Gm-Message-State: APuU4Z9Ur/yEGcPKFT3phY8WMkngbk1xlT20wMKlfmA/GG9Jydaunosp
 govUSBsp42ztPYd8oPL53utKae+Hn6uzPAt/E6GATgG55Q2X13epw0LQiWrztJlZZ1E=
X-Gm-Gg: AZFdTZfCIj8oumSCvuvu35UbgKF0oVs7VXnXDVXfNyba2eoLsdhFL/GBof4dDc30D28
 3vVbKNnu7fJQJjskjoQHrCKAx9FspSenpMiwIJ5KPG1ybvKosfqG6nAabM2IEE/7UR/6oP4VaKA
 ofrlCZgH+pcqMiLtv63frhbzr1U1OVDs4bVavQOeOYOkzEzBRup+BDtmuh+VELXGmDuxE1nL/yx
 1gotItroKPG1QQpKutbtADZvPu1jtDkaQ2wZff2HpSX2s8qVjt8lfzIKQOukdAfP2+4GbLFaXZR
 AjNfR+ow7tNtoExcswF49yRON3qvwFexkVkYUduEVHKWgKo05dkMYl6GO1KLb9GgjuOvjmYvgmc
 Si7nsr3r+BwdVQEI6Zn4pmeuy9GKOdTKpF09epzp9wGtFOL2VvM4kTyxyKRilQkUsVUWWyL7gOx
 Z26YVT2XwO4z/vJfaaD7DK8rk2Vid8M8cdqWUkoDRZMTvbmLNOkVjFSKBPu8ZqD/PToWNhRHdlQ
 Iqj34fBIYtyP6ShIsp9ua7qwDfm2k+VjNqQDHT6XwItDcIln3n2gy323W5F64VeZ0ZaDauFJjWM
 pRlNu01yFat8pHZko0SvEQFvfsQY
X-Received: by 2002:a05:600c:4ed3:b0:4bb:a60a:fc8 with SMTP id
 5b1f17b1804b1-4bbeb90c4e5mr297735925e9.35.1796738160571; 
 Tue, 08 Dec 2026 05:56:00 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07bf5325sm49823925e9.1.2026.12.08.05.55.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:55:59 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id A4C1E5F874;
 Tue, 08 Dec 2026 13:55:58 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org,  michael.roth@amd.com,  berrange@redhat.com,
 vsementsov@virtuozzo.com,  philmd@oss.qualcomm.com,  pbonzini@redhat.com
Subject: Re: [PATCH 1/4] qapi/meson: Belatedly update for generated
 qapi-features.[ch]
In-Reply-To: <20261208132359.2886495-2-armbru@redhat.com> (Markus Armbruster's
 message of "Tue, 8 Dec 2026 14:23:56 +0100")
References: <20261208132359.2886495-1-armbru@redhat.com>
 <20261208132359.2886495-2-armbru@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 08 Dec 2026 13:55:58 +0000
Message-ID: <874icnq3kh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x335.google.com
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

Markus Armbruster <armbru@redhat.com> writes:

> "make clean" leaves behind qapi/qapi-features.[ch], because we forgot
> to add them to qapi_outputs.  Fix that.
>
> Fixes: 2ebb09f34fff ("qapi: expose all schema features to code")
> Signed-off-by: Markus Armbruster <armbru@redhat.com>

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

