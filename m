Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD29606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=fax+fABV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9fE-00018m-CE; Mon, 30 Nov 2026 17:16:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xY9fC-00014g-O9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:15:58 -0500
Received: from st-2004l-snip6-1.eps.apple.com ([2a01:b747:3001:201::72]
 helo=outbound.st.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xY9fA-0003rH-GX
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:15:58 -0500
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-60-percent-0 (Postfix) with ESMTPS id
 98DB518001AC; Mon, 30 Nov 2026 22:15:54 +0000 (UTC)
X-ICL-RepId: 01a22e87-6359-76d6-9db8-d44ae52770d3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796076954; x=1827612954;
 bh=7NdH6RIbwJNbRwWvwTxGmzT0deV3sNHZf0ciVOzaNdU=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=fax+fABVI/PhC4IkAMIJll5wbGKDYW20xny7GHILcd+EKFZMm6OJZoOm9Y5faibuJJFn/zadkkGyfTAZ335GhAEVTnbBPe3PSsmml6phnwjHUZEJSop0541rniNWBZan4ow/b9+5OOtkcSlpoGYYrmxU7lfFw/gLfmWwy7/cmOrQyd05DvVK+4SisWvIof8Fnvbr+1RUXHYPffFmc3igpk5hW3B2G8i2FNEVh1l0By1SMBtxAqdpEyWaSLcvS3yIQ5xIh6pNq2YegCbRVxycZ2robsO6cCYmIGwzV6+03a8RNCNPqGGNjFP6F/7AtPKD95IrHFH0xUVaeGWEZfT+2A==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-60-percent-0 (Postfix) with ESMTPSA id
 43BD6180012C; Mon, 30 Nov 2026 22:15:53 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:15:40 +0100
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 =?utf-8?B?IkRhbmllbCBQLiBCZXJyYW5nw6ki?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?utf-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Stefan Weil <sw@weilnetz.de>,
 =?utf-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A878B68C-546C-47C9-AF30-37B2A09168D0@unpredictable.fr>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfXzQ3Bv7Rd7Q5n
 h4lUoPHcICk9B+5bQXQxD3V0KIiEeaQGS40rVpiMBRUAOiV0rwZfsKJZP7/Z9xNfcMvXa0Ey+kb
 eg9XfZyWTAl5kIFUytKE5DdBlOhj3JllV8VffRfhAQNtPwWPajztzY3sTAsvFFSdDQPnLjxumoV
 gDLXhlzwahZ+6ypYyecu08nr9j1oqya3GQ4z9Cj2ex6CV24KRMPBbOeEuaPNMnCz1PY5iBBTQmS
 S/aMSnSpO6NGuqXpF2Wvqm4wNlt7pdx2YAM9tWGE9Keavn5PjBnFY+RMmZCjcicbMfM5aT0/zQB
 FXKj8n+3SK0Z1yCC9i+DXoEbrmggFGeMIymKYfjB9+JtqD9NOb06faSC8+85rY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfX9zKtN2UrC3Qh
 euOI4isu18MQNpkXf8tohsyazh7iDFoHqMJE4U6FsvFDwD/Y8OLqxMI4bJrqqYnkAhnQinc+w21
 g5MdGDgWJmUg8l48Pnng3yihQ77X3kU=
X-Proofpoint-GUID: MYxLQ1M6CpIROWMtZEgwOuXKue8KXb2e
X-Authority-Info-Out: v=2.4 cv=TdgDJhQh c=1 sm=1 tr=0 ts=6b0df59a
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22 a=fpMW3eChgMEhEGMGJwAh:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=x4US5cqt2xAd_3YJsAMA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: MYxLQ1M6CpIROWMtZEgwOuXKue8KXb2e
X-JNJ: AAAAAAABNzJhuEb/63ozN9ol5zdWUWkSwtbOXOfi2e2ca9O82Mjbd6GMs6GQZQ0rXw9W/i
 98ChuozwHs3eSlRdqzjbQbskWuqaxcjHqY6RNZt+YIyKLnZTUf3n7/5TDhxUzTrfdw5xPU
 O7D6A0I68TU/wGUiqu5H3hZqlsQMBuTDi7mAddimEIF0BxGBFoh/L+8ZXZ8H9QdY4+HsZe
 HajLl2rCGuQSYCk645B4rKkXp6rF/Rc18iReiZ9iM6oYTGPDqkMhzi5VJj1w5QojHgg2Of
 +SeSPQgu7D0YFc3eIC4Noi4LrAS6VBTBFA//mjAMgwHEz66RxYY5A3ZugUlS3aZSJ85VBx
 wbp/Aof9rqSno3da0iIAwJOdx/Z6b/44ZOJcVtRfONHrmsb/Ma5cqHfVjjuHkWYeM0XC09
 V8n96WLIfeHdobkY7GeTX1Mdjv0ZhSHYA8V69uPIHnDhpDMmy32TKQUsEq1m3uZOq3/8mZ
 7L6IJhyHa+8sHczcWim+v4E+/LcyFOZ8iS19K5+zsf3zkbhcL0YvD79i6ZeVU98J0LOyHO
 RYSoUl2dWfCE70QLXuzwJmh/oaH52X2X4JPQEAkiVthBpXC1HCdidbcFWmLIoxU1lWKVrm
 2XkDGUaEpolVAL1P+Kovk7me6VbNUveaUo99tKYhxy188lINkZ4wG+OtqZ27n6R7IIkomI
 3E/tCuJGApnhQ9jNwxa0ra5Hl/q0v0ea8+ISKdphEV949dLYFnkdZcgELrlTS2ESIwYd9D
 pEonaZNsx6SEyki01P63uCH0U0gfRPNdETSZ66K9POjeCS8QkIBRqcubJoiFnPMrwbo3j5
 mQx0kDJz7EHve2yQpp3tx5u8dnWzZWttU+032sNpdJpjNia0bVCAThZeIEj8XnTqKClIb7
 4IrAdy3mvpmE2untzpVH9Ss24LEfGuTYcivJ3qUwkCKn0MvqEXyKCYj9WA6kzauLJV3FrD
 mjj/ZlJVakIy256swXOAqzyopoyxNHFfjHB5CcHQeKIpAdbFu0OSwm0weKLkKZpw5JrXH9
 NyIwWu4k4JGLVBWaK0MX9+r1wtqwVr1GXKYn8mt98u0glqfzfN/DuTa/9gJsqb80En5MeF
 VtaqiJ353buRj4gXFSLs3Hc6FzYdcUWU2fSWcJqhwyvQZmemwy8HR3VwBmVphOJ1iZgcpt
 nKiSyDZWCa26KcrpHoXsJsloU/7NeqwM79PMy5701u2iliOvdrjE53x9MeGyWKkSvQ0xb7
 4uUvfdDhNYvNApCT7+oD52eR0dhvFb27onDbtzEKqZKavmIpHenovof0JQG+9SMKb1O7vY
 /Rmz/Yqldri7/Wo2nRYQwd0DGX4pLV9OjRv9L6ixNnJQ4TdH6jq3KqZnWOKprtQSo6Fbus
 q34ean0/Sy8LL6KDzEFTpZ9riZFpKiQFftkIMo2G21cSAI0Q5CZ5/zLI1ZrqeIn8d3gZpH
 SkiYPJBWBRseHoAYVx13Z++6NiUA4kMGIPnQ5FvMY36ZszAHKR2WvNPmStQ0eymtNepYMw
 RlO7mONKwkaFUJKtxpuSS6IUrBifo4c5cGbNve1e/sOuz2lrbdNM
Received-SPF: pass client-ip=2a01:b747:3001:201::72;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.st.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 30. Nov 2026, at 23:11, Pierrick Bouvier =
<pierrick.bouvier@oss.qualcomm.com> wrote:
>=20
> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
> replaced by _setjmpex, which has the same functionality:
> =
https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573=
b7d114a93af1
>=20
> This change reached MSYS2 with toolchain update a few days ago,
> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
> fails on windows-arm64:
>=20
>  ld.lld: error: undefined symbol: __mingw_setjmp
>  ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>  setjmp/longjmp for windows-arm64
>=20
> _setjmpex is provided by the Windows CRT, so this works with
> both older and newer mingw-w64 versions.
>=20
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> include/system/os-win32.h | 14 ++++++++------
> meson.build               |  6 +++---
> 2 files changed, 11 insertions(+), 9 deletions(-)
>=20
> diff --git a/include/system/os-win32.h b/include/system/os-win32.h
> index 22d72babdf4..f3896763cdd 100644
> --- a/include/system/os-win32.h
> +++ b/include/system/os-win32.h
> @@ -56,19 +56,21 @@ extern "C" {
> /*
>  * On windows-arm64, setjmp is available in only one variant, and =
longjmp always
>  * does stack unwinding. This crash with generated code.
> - * Thus, we use another implementation of setjmp (not windows one), =
coming from
> + * Thus, we use another implementation of longjmp (not windows one), =
coming from
>  * mingw, which never performs stack unwinding.
> + *
> + * mingw used to provide __mingw_setjmp, but it was removed in favor =
of
> + * _setjmpex(env, NULL):
> + * =
https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573=
b7d114a93af1
>  */
> #undef setjmp
> #undef longjmp
> /*
> - * These functions are not declared in setjmp.h because __aarch64__ =
defines
> - * setjmp to _setjmpex instead. However, they are still defined in =
libmingwex.a,
> - * which gets linked automatically.
> + * __mingw_longjmp is not always declared in setjmp.h, but it is =
defined in
> + * libmingwex.a, which gets linked automatically.
>  */
> -int __mingw_setjmp(jmp_buf);
> void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
> -#define setjmp(env) __mingw_setjmp(env)
> +#define setjmp(env) _setjmpex(env, NULL)
> #define longjmp(env, val) __mingw_longjmp(env, val)
> #elif defined(_WIN64)
> /*
> diff --git a/meson.build b/meson.build
> index f8dd3926dd8..35e10d8cf10 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -3209,15 +3209,15 @@ endif
> if host_os =3D=3D 'windows'
>   mingw_has_setjmp_longjmp =3D cc.links('''
>     #include <setjmp.h>
> +    #include <stddef.h>
>     int main(void) {
>       /*
> -       * These functions are not available in setjmp header, but may =
be
> +       * __mingw_longjmp is not always declared in setjmp header, but =
may be
>        * available at link time, from libmingwex.a.
>        */
> -      extern int __mingw_setjmp(jmp_buf);
>       extern void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, =
int);
>       jmp_buf env;
> -      __mingw_setjmp(env);
> +      _setjmpex(env, NULL);
>       __mingw_longjmp(env, 0);
>     }
>   ''', name: 'mingw setjmp and longjmp')
> --=20
> 2.47.3
>=20
>=20


