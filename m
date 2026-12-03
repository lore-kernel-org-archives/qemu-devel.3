Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C5B606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y+gcKKaY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2sg-0006F0-RV; Thu, 03 Dec 2026 04:13:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ2sf-0006ES-Hk
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:13:33 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ2sd-00053Z-Uc
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:13:33 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c51c294cef6so814078366b.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:13:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796289210; cv=none;
 d=google.com; s=arc-20260327;
 b=iydI8uT9uxNA1jpx2ax+FqR0jw7M+X+HLznVXZXPWLkGhoKVHE7XwXbjmL2k/48zSm
 gpkeVYAbdF9WGe/w9dDb+wVasuMiNgNYNA3Qle3SQEvpnRmh6wD6/0yoz0nM1gMpV1Qr
 5obFA7jaEO4foPqmlWn+n9/uYXd8mD1ksYV1u6iVS3nd1qDnMwk32Ib/zFsk+LylM40G
 Si/5uh9z9MkYpWRKmvLKnL9SnDGUN4yjxYJ4ex82xH3Zs2rWNKJzFKuMH4pNOKoxN4UY
 TTElEtGRi0OyUa/3USLPtCIuT6m+Rnzviz1BmzHYHixmPI5VKHXtDN/TI9m42vyrWo1V
 zsyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7VW3DDaLyMFZkkeEeLbc1BzJAspdrrxxAcxugCNMmAM=;
 fh=h9xy1K8dnsDXGPexJrIAdDjM4wGvFVGMTwrm59HUrQ0=;
 b=nO4eNplgZGt/eoYin9j7ih29rSUlUCqs+1LaC+fLMcCY2LV4SZbEy/+EJE/aY3/3kI
 QA1xlaG5GTy6vLKUKHaBCI75rMXyyt1LELhlyEEB3opfMs7EF4M6KAyB5rJBk2Phvphi
 xEZhzo254ZnAK9ko7cqQQRGXCffzvAErgF/0iN9QClPbgLn3ENHljYNN30wUcfjtlQnO
 t1KYyYyw0EeB8YwPPWLRC9W2DHuYR/2IQaYjRYUSCK0+bFfNi8w/FpwsAI35YFIPBDTY
 gyiTt0hpieAdKn58kPmdUbAhNGUezyuP3axifb8RNnSMZnD8vj5Kh1DLRMWvuUCwHr3E
 oVpg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796289210; x=1796894010; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7VW3DDaLyMFZkkeEeLbc1BzJAspdrrxxAcxugCNMmAM=;
 b=y+gcKKaYyHNOkHz2SXiZ7QLdex+r8UaEnLCCteMHLWY0+7icLWQh9jrd48eJctmsAq
 /p31w8O/LnSgXyQ/BJmc59CsuKmuAPBEQBiyFrzbdxNnJ+wkpV6fZXI49eFFMZmsm+SE
 UBJIZnb7e78RaDyKlgAHO7XatLaW5JRJYoE2PuEr1UC/86shzwGghwl7Md22xrkDBslz
 d8VRbhLeqKYXzexRme+sIHb6QoLQB1k25v0mC5GDO2xpRtgtQOZLAmcck2+zXz+MCsOd
 YqgUPPqvHPc6AwA7ye8tmiGcwNmBXkwGWHC98C2uv5q9OiWsWGa7zGblXEwqKSvJq0Gz
 034g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289210; x=1796894010;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7VW3DDaLyMFZkkeEeLbc1BzJAspdrrxxAcxugCNMmAM=;
 b=JhOP/dl+kNZv7QeZFiRT8pukrYzufDP/Rh7JrNV0w6AYp773XRL6ke3TXQm1rGtm17
 3G5BVuqI9xlB6RfyAH45ok/npWJfXLM4VrPf1FtSoX24UOWlEM/ZwTSmVCxsqYAUriX0
 mKIdP6SPmbUw8YbQh/m44ewWS5HhNTSMd7ETHZkEGH7jq5R9YdgceFROV4okK4AjiCQm
 UtrCfSYcCmDhovjwE7ymHkRizZHTX90GUasqKT4NOTXkNFevMxdm1hQyGs+u/sTfIUWN
 mX6tpwmw2on7EUH1HPVksM91zjw0ZgT18DyzOmJphk6xTkQY3/M4HmF3CTQZcqCj6fOk
 kweg==
X-Gm-Message-State: APuU4Z9iuBAJgIj5nkUg05T1j4Y2Yn8K6fM2nkbmEOpOG2k3fEv17ulO
 +DWVR9k+HblMgXUvxC0I1Y1EE7GK6pfK+5yj6Ac0pZNQ+PmOAXY0dOlrlcSYLqN41a8Bojd1daO
 qDwJk0o01G983DyZh+hkySyVEFLEeebp0oS+CQaBVzA==
X-Gm-Gg: AZFdTZf3t4U7Gv+eti2fqW6f4JHcSBHciTlU0A5K2feimYiCnlJq6xGJn9660mIPno1
 8tuxpOiQ5GE2tvOycPQd65yWzMjX2F52ZvyOqkb5G2XmaX4k2nSCXjZkz1Xdf1txDeHZAgp8UM+
 ylbmnI39L3AgEMhRuvmwSwOxbHBsJBqomZEV0YBJfPgs+fg5yVjo31K9WmLO1IP5hbM1GWuKEbY
 BUpotUiNVdhaWrH6pMYEqjLP3A+leeGnkp1jQf8NjZW6eHQaz1yECXrfDwdUXlyKIE/f76V8i+M
 9s9ERlT3JB9E+59mfzYMxus5kD54uJbwZXBjZF5zFgBn4ECs9pf+cesvWSLthurEmp5YKhlkNBR
 K0R87YlQHixtZipYLaf/8zoFXQmnQRRpn9Fdi5fASa2vtlbKtfKe6fUOHZP5lfiUmyPgmt7YSGg
 /SqDI/O70TwYWFQulLs+fb/FylCR/UiFBKghv9T24cfohmrA+v6DoVc433PcrRMQjzGFUrM/X3o
 07o/cvYkd8aVbWijCMaK6g=
X-Received: by 2002:a17:907:3d0c:b0:c31:c767:adfb with SMTP id
 a640c23a62f3a-c513a274fc2mr3245094466b.0.1796289209846; Thu, 03 Dec 2026
 01:13:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
 <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
In-Reply-To: <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Thu, 3 Dec 2026 11:13:04 +0200
X-Gm-Features: Aa3M54oXpNr_0xHIURI6fVor_93toaPKNS1YdZuc2n-xHhVSS5ImAHoDD2_WTGs
Message-ID: <CAAjaMXa_PaTzai9JO4Vid7UnWWBs4vPaXSMUcCvdawS_-F98JA@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Implement FEAT_HAFT
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-ej1-x62a.google.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:26=E2=80=AFPM Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/2/26 00:37, Manos Pitsidianakis wrote:
> > @@ -10144,6 +10144,10 @@ ARMVAParameters aa64_va_parameters(CPUARMState=
 *env, uint64_t va,
> >           sh =3D extract32(tcr, 12, 2);
> >           ps =3D extract32(tcr, 16, 3);
> >           ha =3D extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, c=
pu);
> > +
> > +        /* TCR_EL3 or VTCR_EL2 */
> > +        haft =3D extract64(tcr, r_el =3D=3D 3 ? 42 : 44, 1)
> > +               && cpu_isar_feature(aa64_haft, cpu) && ha;
> >           hd =3D extract32(tcr, 22, 1) && cpu_isar_feature(aa64_hdbs, c=
pu);
> >           ds =3D extract64(tcr, 32, 1);
> >           mtx =3D extract64(tcr, 33, 1) && cpu_isar_feature(aa64_mte_mt=
x, cpu);
>
> This is misplaced, affecting TCR_EL2 as well.

Oh yes, I wanted to fix this before sending but I guess I forgot. (I
assume you mean we need to check TCR2_EL2).

Sending a v2.

>
> It needs to be sorted into the block above:
>
>      if (stage2) {
>          /* VTCR_EL2 */
>      } else {
>          if (r_el =3D=3D 3) {
>              /* TCR_EL3 */
>          } else {
>              /* TCR2_EL2 */
>          }
>      }
>
> You could delay the incorporation of ha and have
>
>       ha =3D extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, cpu);
> +    haft &=3D ha;
>
> Or move ha above the whole block.
>
>
> r~

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

