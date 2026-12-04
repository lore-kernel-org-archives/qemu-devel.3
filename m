Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F79606A32F
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM4K0uSy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSDw-0000wR-3W; Fri, 04 Dec 2026 07:17:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZSDr-0000vu-Ot
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:17:09 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZSDo-0000Uu-Nm
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:17:07 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c52748f6330so17391666b.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 04:17:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796386620; cv=none;
 d=google.com; s=arc-20260327;
 b=Xh6oUsfbnRSk98MSenOwn8YhZps2pMboY/l3/pGUft0MNHe465wnUjjVdEGrL4z+4k
 ArAPG66523cRRPd+VKtEY2E9oYzjF0jfVTQV8W6ZTBsY+Uc6BafnPqxO3xtv0vJtv5GL
 t/C6lMZDmXwjVAe4EoyqteDGXd12zaIOxUWJyXwPX24kvxpFyl69Oy6lsut19r1zFBq2
 cygP/9hSb7zhHkKNkskcFI9sO14B2MfyiJ8LVZUbv0ziE2QRDPzA/E4n1eUnRSP92ihA
 8CqH1/54VdyrKRWGWrNpWCH1wGLdZFozlGMN+gcXdiWvAScOBhVW39RGhYlGr/KtMyE6
 p3Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zBJGLGS9lnNa1hQAn51c1Vfu3uqXc5lQ7IbuZnnm1iY=;
 fh=9E9Pg5VZrJ2XYWd1V+iwnSFSw2qAuqd4VemVFzEA5ek=;
 b=WWVhKOoPR/2kwt3j2YFvfkpQcQyy9V53cI1uXuR03NXbS0HuptfdL/EPgYkSa8WUC3
 nL9QXZ7VQn1JoNNIkz/wmpiYqdn+TY/R//UXKXlm4q6+J0zOx+SGsct9CfOEbg8J0dQf
 pjEKmatAo1ih2agw5bitqWaQBVM5z+mgZ6Ib9jn+5NMo+x54EAHWLrFlQjb0dlbkZpuv
 C4kgMfEdMOA1xkLPoLzJOFexwQspUoqDFOniv1NhCyjr50Z4CIwEJRLMiitLE0IjI0Mb
 B3ptdjrdMPik3xVDLt9HUaQOZmG7h28GMa1OdKzZ5th5Sreb1IedpxW+1xTJNXlCsBE0
 TAXw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796386620; x=1796991420; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zBJGLGS9lnNa1hQAn51c1Vfu3uqXc5lQ7IbuZnnm1iY=;
 b=aM4K0uSycyJtasMh1r6vb/w6ynS4OzwGsLzbz/Zm70agVyK8xLNIpcajftosKitMbo
 EfHACi3EO+dDiuAZYGaX1HmrlAZsO7kfPU7WWl83iEVVHWlbuOis3R7dvuUVJgtV00Xz
 s0ua2E40W/cqcAsfdp3r5mkLXb3lNIujhP1lZWEWoAt30wZZuo1PPIpkmUvmjaC0E3TX
 rXPO6EENuhZ0GiQmRsQqUlyfRH+kDWucgoIVrg/TJ4Wd9EyfCm6wi4hXgEHvHXfKO5js
 D6JZIjvReP0bwAaAo8Ix9huDsBo0xHL2azlgvi7p7/zpiYMba3na8rFI/YKNYMXggDXF
 Oa7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796386620; x=1796991420;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zBJGLGS9lnNa1hQAn51c1Vfu3uqXc5lQ7IbuZnnm1iY=;
 b=ThB/gznGU3EdG5qbnVqtxJiW7nD0e3udl9UK4evI9700ZsYkSUQaSeXLzxxXIZGVom
 0Y01sm6CctiSwQncXtxOzrEzdfWQTgqnNGf9R0ulQ2d9Ge7C5m7eLIHBRdeIuYIuN4dd
 hYYhy2hlyjjJRKgIecdyfaroO+nIr3o3ziWjxILaeVVawwqJMG0NSBL6WMI6hU3m8Msb
 TYQxsc0yBTiKohMjmwnwzpi4avBSqSpHO2Z3KdPYxZzFUeons4EDLZILY1ywbPvpU+hQ
 CS8bNZVbq2sHencM3RX8sIQXpUlXrA27Bunj8ZxUfwDxFZYZn/VQ5B5QUvO7X3Ar0JZU
 uXVw==
X-Gm-Message-State: APuU4Z9byCloy4xzpxKdI03jmhfNLey20LzynXpimetvInoXfT+lkB5X
 CWsUecXMopUJfLFP6TT/CmR1UjRCinxvIIC2nyGsIZOvFv3gO0Sf9Ur6+iOoY4Zm8KRjKU4aUgg
 l9GeM52F5kRZUnGe5TPEyFaq5dckv7l4=
X-Gm-Gg: AZFdTZc3N0zrSa3VyZ6xbWNDd0QM3kGimSizP5+S8AFxT2CGBsKxbpTyBxSo6F0VU4V
 ODOlUVxOlxXhH/Y/z0fepBO1OjrNYU+c/d4t71HeLHWJBaGw3txgpRsL+qJnoMGBIDqzeikiSHK
 vxOUPxyi6CZXReruk42l+Znkt1a/s0GAreMH0MXlnB4QfBL57CD3KXqJZmjUuigNMzLCYq6gXaD
 aVoMPmY55ydDwhv3WAyGqKFOIIcEsQYr91QQZMXkmIMCZWGksEcmoji3aMMl2ejBkerzt3dAt3U
 lupRhHRomQ4Ibj2jXp2FAu9903E5090Bzn2hXNRpRJA15efUzFJZueKgJSVwBN9pTCDlFLOZHLz
 N4Vbj7wP6QCS6Iz56XFu5mIY3e+4zjdIGDlleOC+jR6i9fDfM4iegRzF/c4OM8qwGuohJ5joMMz
 lksPGu7Qv+CA==
X-Received: by 2002:a17:907:1b06:b0:c46:723d:600 with SMTP id
 a640c23a62f3a-c52624c2857mr122937566b.41.1796386619769; Fri, 04 Dec 2026
 04:16:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com>
 <87fqwd6z1e.fsf@pond.sub.org>
In-Reply-To: <87fqwd6z1e.fsf@pond.sub.org>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 4 Dec 2026 06:16:47 -0600
X-Gm-Features: Aa3M54rA6Ie4N6-nbb2Ct7ODWRlt5OBli2G6lqvrrayZNXAxgkV68fgqcyVlCfM
Message-ID: <CAHDi9toOAHb_XQGPAaDnrO+aazxkqEndAhGEv=DynazAB0E1gg@mail.gmail.com>
Subject: Re: [PATCH] system/memory: Convert MemoryRegion properties to class
 properties
To: Markus Armbruster <armbru@pond.sub.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philippe,

On 4/12/26 12:xx, Philippe Mathieu-Daud=C3=A9 wrote:
> Just curious, is it done with LLM?
> The assert out of nowhere is surprising when reading the code.
> Maybe move the commit comment in the code instead? But I doubt
> we need to check. Cc'ing Mark who did previous conversions of
> this API. LGTM otherwise.

Yes, I use scripts and LLM assistance to help audit the tree and draft the
boilerplate, then review each diff manually and verify it with the QOM
unit tests and live QMP queries.

Fair point on the QEMU_BUILD_BUG_ON(), it does look abrupt without
context. I can send a v2 with a short inline comment above it (or drop
it if you and Mark think it is unnecessary since hwaddr is always
64-bit).

> Does this clash with
>
>     From: Markus Armbruster <armbru@redhat.com>
>     Subject: [PATCH 0/7] backends/hostmem: Make QOM types and properties =
unconditional
>     To: qemu-devel@nongnu.org
>     Date: Wed, 11 Nov 2026 13:23:35 +0100
>     Message-ID: <20261111122342.634370-1-armbru@redhat.com>
>
> ?

No clash: Markus's series only touches backends/hostmem*.c (including
making the existing "hugetlb" and "hugetlbsize" class properties
unconditional in hostmem-memfd.c) and util/memfd.c. My patch only
modifies TYPE_MEMORY_REGION in system/memory.c.

Thanks for taking a look :)

Best regards,
Alejandro

El vie, 4 dic 2026 a la(s) 5:55=E2=80=AFa.m., Markus Armbruster
(armbru@pond.sub.org) escribi=C3=B3:
>
> Does this clash with
>
>     From: Markus Armbruster <armbru@redhat.com>
>     Subject: [PATCH 0/7] backends/hostmem: Make QOM types and properties =
unconditional
>     To: qemu-devel@nongnu.org
>     Date: Wed, 11 Nov 2026 13:23:35 +0100
>     Message-ID: <20261111122342.634370-1-armbru@redhat.com>
>
> ?

