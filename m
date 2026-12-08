Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCB9606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BsMpmfCr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xavgH-0002gZ-OH; Tue, 08 Dec 2026 08:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xavgF-0002fy-Rv
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:56:31 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xavgE-0003N5-BG
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:56:31 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so2183991f8f.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 05:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796738188; x=1797342988; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EyutSHuvIZ4yXi1jMXFZOvSElC0FAhAktthn4B1XVwY=;
 b=BsMpmfCrP5mhT5zQv7bbXw6Slk7booxMlhcbpgVkxkKUhwRWNX+ZfFWZhrVXAfNRVr
 Yl4skbJy29E/WUCInHoUQ6KWMoigCLd06dL/W9pNBqXcoidD+b+BjavC9fQ9aVz/7v7l
 eYZL0Q0oQQxhXv3i3e3hz9LEd3OLFHwbVPwFIAgP272yDQ4bCPj55XHyqdC7WVoRq/Qr
 OHJiJ//WFZ33fBkSDluDomdJm2f3Ztql7Or68eAGoMdzEyifLTrbAPUfIFa/Raf+cveT
 eHL/utCeqWnfj0grXXU3TCM2X02mO2xI25whY9AsmM29W7VVsCEVwiIpJRnQXvX6o0I0
 /Waw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796738188; x=1797342988;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EyutSHuvIZ4yXi1jMXFZOvSElC0FAhAktthn4B1XVwY=;
 b=MEkqmtohwhA/sw/IFLCDzRQHn3XLq1qHFhmbfnJauqK1D+kHqlrDIZ4EYihAGtToXZ
 T6vtvxEUUY+Op8TWPve4lUtvDSQG3RXht3wpHTPJS0JfbnVbNhgdzewszNTKlxnBKaII
 Z8b2zzYlqAy8Yl01Fm/8zw2K9gYHJBg6l/xO27IX+ZzIKbzZmopu3mxSfh4eqZ2/9snF
 9nipiOLpdpOJePJ6xBLSMMIo/CopX8Ri0Ld7N/kNyOK33tj+7PeFVEwXcTscjKyscMJa
 C+oIoPaL4wJ8ho0GkKvssCM/H+YPpI47Lm3JFhldQYiYY/xkks3tq+QHXg9kqToNha9W
 DqlQ==
X-Gm-Message-State: AB4q+uFucx39AMAEWMD+QOXuLQ3H4ZqiPBvAcWEBL1184IXBZ7eMGSSc
 +igFSu9iAzKL3euRI5qOwpjVM92GB/HCx9YFY1RZ4urXJPj7Iv9/CvloWlxwDO69GIE=
X-Gm-Gg: AZFdTZfWL800nmM63a7XOiGd6iOTVm7nuqW+EJIvuqXCRWnpHW1AmEbMV2dIz9mP3RR
 75V8btVtvhanQkS7xRHCVZZ7vVyVxfPzDJJhCgXS/94ZL7i9LNXABR3Jj3EavrPz4GGF/XG6E23
 vV2RmpwgPZRhX/w5+eBkQXcIjXLIK6wTIllGmuCyfWT7txCzIRJZySDsO/91TdaubF1OM9a/cpI
 UplfeXnlRF2juxEKWZ0O0S2aLKNCob2P2zR1fps9MLmxGsPlA+gsfHlHyDfJyZykVWrL7pkx+t0
 9iPwO9LfyE/pfU9qA4t10vnT955rfoco0GRXHIeRyZJ8zu/zVYX7gnUBgslg81AJwzyJ/UMIUo4
 XGBPcH8QLCbxhyNBsOyM1NiwLQduu2FfIjurJ6sSWSF5qsRAKwYOMChGrVqYRhx2vsA4VboJPsg
 hRBOZQF2T+qyahkDEqTBgVPInphaPBPJyakLlKYhHbe1Izr34KJmt9xXQVarTUpAh3J6h2H9F25
 jfEW3MLKAOg8e0gNQKT1TnReVWeLrZ2ajYX+NEsQ1JTWegoQ/G29eou2LtydIacP1QC/2XwMA5R
 flz6FoCld8rgws58Mo19Lkl/RFmh
X-Received: by 2002:a05:6000:310e:b0:4aa:2bf2:4d98 with SMTP id
 ffacd0b85a97d-4d1e9b1fb47mr30667645f8f.29.1796738188185; 
 Tue, 08 Dec 2026 05:56:28 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm30768598f8f.54.2026.12.08.05.56.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:56:27 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 816615F874;
 Tue, 08 Dec 2026 13:56:26 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org,  michael.roth@amd.com,  berrange@redhat.com,
 vsementsov@virtuozzo.com,  philmd@oss.qualcomm.com,  pbonzini@redhat.com
Subject: Re: [PATCH 2/4] qapi/meson: Add missing .trace-events to qapi_outputs
In-Reply-To: <20261208132359.2886495-3-armbru@redhat.com> (Markus Armbruster's
 message of "Tue, 8 Dec 2026 14:23:57 +0100")
References: <20261208132359.2886495-1-armbru@redhat.com>
 <20261208132359.2886495-3-armbru@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 08 Dec 2026 13:56:26 +0000
Message-ID: <87y09zooz9.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42e.google.com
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

> Most, but not all generated qapi/*.trace-events are in qapi_outputs.
> The missing ones are left behind after "make clean".  Add them.
>
> Fixes: b83a80e83113 ("meson: generate trace events for qmp commands")
> Signed-off-by: Markus Armbruster <armbru@redhat.com>

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

