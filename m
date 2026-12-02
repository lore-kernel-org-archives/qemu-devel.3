Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8430606A33A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ygI8HpaQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmSw-0000Od-LN; Wed, 02 Dec 2026 10:41:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYmSs-0000Nj-4o
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:41:50 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYmSp-0003Kz-NG
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:41:49 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so101319205e9.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796226105; x=1796830905; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Yj6BktGPow1YqOUN09OuuRoee8z+9KdVmwoCT72AsuY=;
 b=ygI8HpaQfo7R696MBVy+rAEM03GT1/2VL00csQhM6h2QBSQvo6tE5app200SlH7/zB
 Y2i32l6diIYvThqigmSwvYO8BgkcTePLxChh0CA+Uxf/OsZWsX7adTLNbwBOjYq9r+PI
 9/BGR4V3mwppHzHaTgcmEVpja34JWpPFS6dq6hIsaLa6h0hodVdX38Ss8/MPKhaKFf1u
 ZOV3zAY91VgO0CW6BctZq3MeQlZWdjcsO7tLispneVBqY4zkzbNl+2cgT5+LyI5ya3si
 OKxdyMdICtiGvLFaNADHfuyxtk5IwC9ebAl1iZ6cQCZ7Z3m5epk/QmrBQ/jQFmkz3OvV
 ceNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796226105; x=1796830905;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yj6BktGPow1YqOUN09OuuRoee8z+9KdVmwoCT72AsuY=;
 b=vLq/MnYg9nL8DJJT/92i6ALd7pzG8XUY9g02fDbZI/v7smoQFfTmOhByeCyVARkSVS
 WUgN+/7uio1CYTDjHOw4hbqoyMyeg4htzALP8EtGdSbTvB3PmDYgSl7rHVPKvFYUAbQY
 jJKW6UEThnOC0QGwJlVdMpBwM9px7VFVlAqpky3WYSNwFde/TPNkVfijg1goTxhEZqbl
 3lpHYJOHcQ2t1xAwGHCTqgR3kNshKHk15aW/rTIN/RKMXqHlP0Wzox2BEYT9SeL+ZyZ7
 VoY1fKQNNy/V3ocmy3+IluolYoA41g0DVedFSGDzy/03v0xc+L376dNs00dP/DgWIlcg
 f/GQ==
X-Gm-Message-State: APuU4Z+nyt1UrI+DglOrV3mJdcAv7eoB4n3yrBFhLjrKJOTn5BV0a/94
 hS5oWjCejrCkCWjlaRhf2sFqcbefNFC/Cg5H2nwA78k66wxTFFrOuj7Rb4Ur1dRrTuk=
X-Gm-Gg: AZFdTZcKPs2J3LFTO3RS3IIGcyt7hUth9aW1eB3/QWG33fr89AlrH04ri+lOLwNMaTR
 tVtFedyGGcjbKMq7uWPc6y0YKkg1xXo+pfmDVAsbJI+3QNsyQAJeJYpuwvDlOsjVUA948nzmiSG
 ktwIDG30K8HiE54t5Q6aRKec/jzORFoWjRQKIoqQ2e6Q6A/CkXzT63Ot0CjJcAiN2j70LWiw9Xh
 UlWH5IEyRt9fvR1MH/awGlnE+4n6a7Ut5XxK3mQ+zavuh/i/iQAPqqYRt5ruOPBoTzFDeBkxHHL
 UgdFl8Eg9C2c+b7sWha9Cw8wQpryyWnn8GXteEmSLq+GY5klKPYGX0rcQbfN/k0bmPXNaTCs5ms
 lRgatbTIlDTGUwrm4beC3omEHvqkgmexr8gDy3NWjS3gu0syZmnl/XTXR1QTiePBa/WD48PHAjd
 lscNaptWWV1J8pDMNWsh/5HLU8LCHKSOpaAzvlaVOIWV65mbFL52czbibETjVSM/qrCFpNKiZ55
 83uO4syZYPTqKWj4j3rBwJ6xcv3u7DXjNcEYujjQP+0M4VXUCTvtk6HKKkFA/DPSfoJvxTvaPD1
 Pyy8k5KP4tMMEiX6F+2XwofZplkRVA==
X-Received: by 2002:a05:600c:4e0b:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bb8881ae90mr831539835e9.32.1796226105422; 
 Wed, 02 Dec 2026 07:41:45 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm89707514f8f.24.2026.12.02.07.41.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:41:43 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 1ED395F9CE;
 Wed, 02 Dec 2026 15:41:42 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  Niek Linnenbank
 <nieklinnenbank@gmail.com>,  Peter Maydell <peter.maydell@linaro.org>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,  Brian
 Cain <brian.cain@oss.qualcomm.com>,  Strahinja Jankovic
 <strahinja.p.jankovic@gmail.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>
Subject: Re: [PATCH for 11.2] tests/functional: update to newer sunxi
 kernels again
In-Reply-To: <20261201120644.2591936-1-berrange@redhat.com> ("Daniel P.
 =?utf-8?Q?Berrang=C3=A9=22's?= message of "Tue, 1 Dec 2026 12:06:44 +0000")
References: <20261201120644.2591936-1-berrange@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Wed, 02 Dec 2026 15:41:42 +0000
Message-ID: <87tskv1yh5.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> The recent update to 6.6.44 kernels did not survive long, before
> armbian purged that version from their download site.
>
> Update to the newer 6.18.65 version that is the newest version
> published which has 'linux-image-current' kernels for sunxi.
>
> The newer kernels do not detect a gmac device, possibly due to
> the driver being disabled.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
Tested-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

