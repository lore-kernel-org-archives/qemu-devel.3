Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC8F606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S9OSU2wu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2pQ-00051W-Cc; Thu, 03 Dec 2026 04:10:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZ2pO-0004yW-A8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:10:10 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZ2pM-0005ih-0g
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:10:10 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so146341925e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796289005; x=1796893805; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Vf5KYax23DvIP7XAxCrcjT2CYvAXF72ZzciYHT7jBkQ=;
 b=S9OSU2wuna5hiYV4kCxSsghuBabOFy+3eZT7VmI2fPV6Oq4FWxkHTQ0t0Mmagdm3er
 qfKmKWlVAeqTWnyDwXj5ExeB/fC01SqOD/P7QGAXV+r3eqbzlHBFaaCNL0sBVlJhUR15
 RGsMz7sw0lBasr9FcVBQv1sNo1pMQ1sdeTB3V1dvswiQrRiDTCgkFIis74AR88bjG65w
 0Sof46rWLYHydRhUljWWOII25KgcGrkoAst06NPMZ54Zf2wDxqoR82r0XXgcmJYt7Dco
 hpXRrYMqtjpif//NYqtVtSn7HQqmn564Sv/0G0h9UFYYVGs0dLFnevAO4b2oGkvJ8jA/
 gyLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289005; x=1796893805;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Vf5KYax23DvIP7XAxCrcjT2CYvAXF72ZzciYHT7jBkQ=;
 b=IEE6YXaxpB+jq1W+fRC0DbEEQN97fvV19Z5igVPDWI9LDrmzXW10hjDYfekNczozJ1
 7+pdllrjVtLlVEKnmpC9wOWIa3Yn+EWL8LGvV6WR+bW/0HbPMgUtUBuS4OuSq5K7jxg3
 NaxFpykXsYJGqd3VKNxw6sUt/JRRiqug8CBkqsQfXmAxXaME8oZ+eAonqtht1GIEv8uW
 wVhenqecT2cVEN9GIDHSmRtkL5vcuUQT8DneAwq0KfPEDjyzx+LjRpK4KX8l2YBx5/LY
 3OO/dMZlXiFweKmlejanvPGBZnRNBMslRBN+/iS0KOmQSp6n1O8+LzATmhZ/cBoFnPoe
 DMbA==
X-Gm-Message-State: APuU4Z+RkMEohngdcXo15THRIkShK/MwinPinr+XWyv4HAlONF9WBOwi
 XsDmaShD3qe29FqZYiMHn4lC6PAsmA+eTc+4dlbyaOE5P1rNhFruAQyxdSoR+2pPbok=
X-Gm-Gg: AZFdTZfewaMhH+LRbVodd9Xc6aZJ0W6AYr9uMDeUOMT6h8czxJZb73Nvs3Wg5EJ/Tcg
 JCx7RrxE41x9aNEGU7hAhhXAbUOPAbKNIWDsFrm6V2yR+AsZtiM366CidQesy1Ol3OOOVE+eW/e
 lxMIIzMSi5f/cxH9sPERkHCOLpW4JXD2eXFIWglKYdGi35db3MuylAvYp1E0RQJQOUvC3U6tlYy
 NUPyx5Q7mSjmRklGPUY4geBGuna4n6iOQVYzZRziJyTG9CF/qDKw9mYPC1YckXcKlM9NexaSZsE
 8JJ7nBuOhhn9QKWmMaREbuIMwozLrVN0qrqfqUoibA3SDMVDLhQAcywSzEPNJ4D+uhCihWDWPdf
 DeifCOVU8oPwKex3Sj3maw4tuU/Z+rqJ303nNLzxeBXkYD4zfMXvU2x1WAT9nmZP+lRxtamw/Wn
 c8Sywm/7qSS//RDYMuyq+di3NnmsrJRbkGdy0uBXMhqm6wlO8R1uay4PE3lwxuQ8dBc6dp1a3jG
 aAwWWt0NLEdNZmwB9EKA+I8lLV1B6Z7Arm41hTmtVr5UgaDfHfb7aX8rP9obbOEMQ4+RCZ2a14y
 veY7MASVRvTAejGClwQ+k/aN745o
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr784905575e9.26.1796289005169; 
 Thu, 03 Dec 2026 01:10:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00dafdfsm56151795e9.12.2026.12.03.01.10.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:10:04 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 5AF5C5F885;
 Thu, 03 Dec 2026 09:10:03 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org,  Aurelien Jarno <aurelien@aurel32.net>,  Daniel
 P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>,  Chinmay Rath
 <rathc@linux.ibm.com>,
 Helge Deller <deller@gmx.de>,  Chao Liu <chao.liu@processmission.com>,
 Weiwei Li <liwei1518@gmail.com>,  David Hildenbrand <david@kernel.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,  LIU
 Zhiwei <zhiwei_liu@linux.alibaba.com>,  Pierrick Bouvier
 <pierrick.bouvier@oss.qualcomm.com>,  qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org,  Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,  Ilya Leoshkevich
 <iii@linux.ibm.com>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>,  Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org,  Stafford Horne <shorne@gmail.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Yoshinori Sato <yoshinori.sato@nifty.com>,
 qemu-ppc@nongnu.org,  Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>,  Bibo Mao <maobibo@loongson.cn>,
 Xianglai Li <lixianglai@loongson.cn>,  Laurent Vivier
 <laurent@vivier.eu>,  Jiaxun Yang <jiaxun.yang@flygoat.com>,  Harsh
 Prateek Bora <harshpb@linux.ibm.com>,  Nicholas Piggin
 <npiggin@gmail.com>,  Aleksandar Rikalo <arikalo@gmail.com>,  Paolo
 Bonzini <pbonzini@redhat.com>,  Glenn Miles <milesg@linux.ibm.com>
Subject: Re: [PATCH v2 5/6] fpu: promote force_soft_fma to force_soft_float
In-Reply-To: <17a5ac94-7311-4d11-95b9-524ebb34c0a4@linaro.org> (Richard
 Henderson's message of "Wed, 2 Dec 2026 13:43:29 -0800")
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-6-alex.bennee@linaro.org>
 <17a5ac94-7311-4d11-95b9-524ebb34c0a4@linaro.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Thu, 03 Dec 2026 09:10:03 +0000
Message-ID: <877bhq20ic.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Richard Henderson <richard.henderson@linaro.org> writes:

> On 12/1/26 03:30, Alex Benn=C3=A9e wrote:
>> Rather than only tweaking fma allow any hardfloat test failure in init
>> to force back the softfloat path. This is going to be used for
>> testing.
>> Signed-off-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
>> ---
>>   include/fpu/softfloat.h |  6 ++++++
>>   fpu/softfloat.c         | 18 +++++-------------
>>   2 files changed, 11 insertions(+), 13 deletions(-)
>
> Why should a libc's broken fma disable the use of hardware addition?
>
> Nack to that.
>
> I'm open to a function, void force_soft_float_for_testing(void), which
> sets both force_soft_fma and a new force_soft_float variable to true.

I think we can probably drop 5+6 or restrict test-hard to just fp ops
where libc can get involved and break things. Is that just fma() or do
we also need to cover sqrt, compare (isgreater/less builtins) and
fpclassify?

>
>
> r~

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

