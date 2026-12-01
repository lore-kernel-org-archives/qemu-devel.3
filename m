Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDB9606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xClKqbqJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHc6-0006ue-NI; Tue, 01 Dec 2026 01:45:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHby-0006tQ-So
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:45:11 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHbu-0003TI-Tu
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:45:09 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67da62357acso1215851d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:45:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107503; cv=none;
 d=google.com; s=arc-20260327;
 b=Fnjf26cNAOPPy6+2Mdogk5yHCHpUJ/5oEjH5qVftps90bEfQfRK6K3jUtKZRYLMOmD
 mqyfPXHDKRlPctah4FIibKoXtowigVRCU/v7U+nW7qQZicSJWIMlGssLgDApbr5CtQZA
 zDAwUSG0ZPhwAJVOszGVy8qpBVeuGyEpm0hlB2dADJGL2FvfI2M4ndCJ3/9IZnk1MD+w
 2qMZD+Bj73ytC1xNlkyhx0AH2Du8AUoj8y0rrXku6uldj1+M324TvmuHAjt1FqXbb9um
 hvdSJraK0bp9KN2z/rIspbDc1HEowNIKxmY7Q12Nkw3TfVe5noqCG5Rq7oG4qdylfnEY
 PsGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lmD3RnyVUTYOgL43Ibxb7xX4Bwp0IcgddLYamqW+q+s=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=PQO7Yly9D9JUOeHM0AzOufPcMMf4SdVFDMxP6+rfSu/DNtBjzF8WxHaMrgYVjSHnqv
 eV6/sM+NpJthOTEerhLy/C3ZMasyJlV8H2pMjthcLJ9bWdwllw/igrgtKf9xE+IIrZlj
 DhES/XK+TVJm5FxRL6WLhwIZdzvfnoneiddREgea9G0UVrpDT9v8HhJcTZ9ig2sTl9dY
 h6DXL6TT71yXDnaozSg4A9BuTw8OtpxzUN2uGZB3y0E+BZICOlWVIfoevDJ702lWf+3Q
 oieFLuqTcHtXDUu74vVpX+So1TOHZqZkn6KNhby42ffn15gsC73BWzXty3KFUgdsQ1aR
 U+UQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107503; x=1796712303; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lmD3RnyVUTYOgL43Ibxb7xX4Bwp0IcgddLYamqW+q+s=;
 b=xClKqbqJCihg1nLfdZvrSvkZsW8BXhbsZUO3sO2HXEGL4kvtmjxAdik7dzQvpnoNN5
 Ogns3rzf+2Vp7QjQDjXumi70XyMjcav61vF9LiU+lTP4iicBbTa2RtUp76z6GogxzgrB
 rFUoS4sdxgt5yXVTccr4uNa6oGDlsl1EN0eSq5d3OV7Kq2T04of5Ax3uT3J5V62eIul6
 OnhEKO0ZzcqSi9pgpoLKJ28x11TV8NkHIcIh4KvZWnFeBlQ/ibjfhXvvcUCHP3YdXZfh
 hrAnS0JGQVV2HV7wluk3tSeYOCqF8n75z7N9Q5NL8kL98n+h2uDnu+iwHsThuj3ToVcE
 BgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107503; x=1796712303;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lmD3RnyVUTYOgL43Ibxb7xX4Bwp0IcgddLYamqW+q+s=;
 b=vpRAyz9+Q3VLtYG8utECg2dkTbqjm82y++8BxvWLln1qAVcx1Cnk7i4ctr/xXQeuAv
 +lSmlBSJgD0U8iUhnyyxZuImrSu/XcUhDEpp44NfQGLuvoUQHFwAy8E4d8dkC5zllO7E
 AXz8djiEpffKKd4NSaoBi3PF7bl/94oyq2xtQlH2bVy+Q3Dv+lTvfiUSQTk7TtEOKggs
 l0j6ttjuXWsh3C7KjLwjsGxMbAicY7HX4IAZIlyHUyd74ITneyFTb2ZxGRAnqywfgOjQ
 phe+lLQMzZoLhr8TJMKSPNAy9cRocxWY2U5PA6D3Q3eOR9HXrlxULJ5n4EdcOP3wITkC
 H2dw==
X-Gm-Message-State: APuU4Z/w3m41TZOCZOeTpZxCXeJz4Ggwzqb+tlPQBfGifIiFO4hc4OtF
 Q6mx96ijbKWFETALbQ3Kbk7cAQ6Wqthjh6miGhpXfY3IQvuWDFUxPJ56qkubF8sc33JDrYve40x
 ZKwGaldDuhFt3notwEAFlO7m2kPs0+Ig=
X-Gm-Gg: AZFdTZckxu9XFWk6ds2h3z1E8r0i/XAN2ZI1m5gE1OqKvYTeYwgE0aZO3EObbiqcUfP
 h4RNU3fuCNhzwMNdywG1g3UdOsZLTIq+7w1BQbXBRqTcJoNk9xymRIw9oTjIzrarHUCG/byQT4j
 Oob8DR6n9ccUySPbW95HnLArCvG1fhU3/S9ABM/pYTIg3GnvHcepGEl4wH2su/DYnw94lkAWTnp
 eOrV1rTzUhhq19fB6jPyMW1Uko7tzzm1KNulOss3dKdx+22bSMNrZd3B8AIee3rx9G+lS5QMMiQ
 ckwA7xIjq7XkcbeooQLNPOzLDXMSEfIk6PiB8wdUbIa7rtITONmm3kqz5H4ZDNCzghHOmnIZ0GL
 f1DlK7lOuQ+foxd0TuglHxJ9zq1OKb5BzwCclqT2uQMGjmFlaMYgvwZuxKpBBFtr7OkVuRls=
X-Received: by 2002:a53:ac86:0:b0:67d:abbf:f8c8 with SMTP id
 956f58d0204a3-67df44dac20mr17535329d50.91.1796107503063; Mon, 30 Nov 2026
 22:45:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-1-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-1-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:44:50 +0800
X-Gm-Features: Aa3M54qSdNpR9TkJbns8yNmXj9cZ9Zdz40Po5TceniQhzmoQcQP5rwgLrwF0Y9U
Message-ID: <CAEUhbmVuNDtY15WoUSdz7JQhjg8XKcmuwL1a+0gLB+T+FLP24A@mail.gmail.com>
Subject: Re: [PATCH 1/8] hw/audio/via-ac97: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12e.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:48=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/audio/via-ac97.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

