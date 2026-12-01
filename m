Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B18606A33E
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHiJ8Z9r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHtH-00013g-Cr; Tue, 01 Dec 2026 02:03:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHtD-00011P-JJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:59 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHtC-0000Dj-8Y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:59 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67990a45e02so11799141d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108577; cv=none;
 d=google.com; s=arc-20260327;
 b=dHjAJYzlZ2m/aWleqk4s++DlxGmz0RxRue85P6oPZGib/JsC8DUH0iZ40TxLWf3ZU8
 3cshTLkbJOo/8DEYHkKMby0+XKpaiBRc3TspKG/bqURl+ZHnI0xY4vjUt8ZglydvaEXz
 /RKiyjN1mrirBDZGQs3/QsMU8G/G35Fc9eKinZzaHpHC7TYHwGLkJMOqJTQeOOyrUTKG
 5KBbAn2zrDAMF4ktOFxA0c3bHKlD6zYmLPpwQ8XtTpcMxGwv+EXIfl2827Qu3nONdA+d
 zVZtTgOxJekKeu3qdoESOALoDyVbgOAAZbMCzM2HQ0ixW1tzL1u4DHQdZpyUnZ+uMc4M
 TNNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1rB4gUbvUiWmYbDf7wqTAA3fSAc0px9oo/72O2SeRUY=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=fdBInNOYZUuT/py5+xXRAvncdUOH8svnAHzYYgGPNugN850/Kg3KZBTXcNbH/DX1Dn
 b9yqyfBZj+/AsJHfxQrXq6gfCaYFZ+WemcwpIM8m1TPgcAJndW8i8aFfBDxiYRsbNA0F
 lfgFlH0ivI630BoulV9ECeGGRwnmglOER5SULjY0vhtcAnUBshkZADNP6kt1/3/iGcFx
 HcQvY6duAQmDwTDqUlCW0YMZqzP+PeTrZ6XOkRoiUbiBnOYpjQIIi9OlGv8+KF1YERer
 ixJjG7t2I8tyIfVZTid20q72/nfOqlM8uLWMoxAVwn3FPnn6gCfg8f/fZQXdjjbiUDxg
 3Ghg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108577; x=1796713377; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1rB4gUbvUiWmYbDf7wqTAA3fSAc0px9oo/72O2SeRUY=;
 b=ZHiJ8Z9rZdzLfdS5EumTyP48SzVxQatPe5aZ16SztNxSkD4oswTOKB2dmMbJHJ2h5K
 5c61zjFub792H+JTI8C3fZNcfh8pACXIjc1KUtJI2HOc1d7Z+iJx81xWr6MypbF4HIpx
 KAL4yA1+QLo5adURHpzmEpKTHT4Ozlx5faFjiZ72M5O2NDjgR8UxmsfYOihOVIXFRz0D
 R3fTghlQubH65NzWYrf1j5CE+PyDl3XlkDNsbsf44PrIU1CwhYPAROQB7WHFvkFka3xn
 hO2egNEhp/8ttR+COV8OxshoMusA9CDVy81xzGwYYYqnbTYf2UAcI/XUJC30cY9c+8Jw
 Fpvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108577; x=1796713377;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1rB4gUbvUiWmYbDf7wqTAA3fSAc0px9oo/72O2SeRUY=;
 b=PhCJmVtZaam9BEL3kPYTYPRL0jK+NFGioPsK4f+IxRU7Vy9SPcqrLOOQQQ5uwt3RTi
 M/SgG+C87mzeWOsvBXILyfO6SSFpugv/M1rrV/UlnKzCZv1lskq4zVadUYQCF2R8utu1
 ALfLt0rGUPk/uTmxS+HK7Y68oX0C9Y6vsZEsiKlhge40/dpn+uukEspuIXNiLlOVgnC5
 rWMmxfYzOwOyl5te4Ax2Ntrc24jAuiGuFro2+S5vCvv+kEWDH5/oS5yTNv/UEo0BKgC5
 NdVNx/yMT7ok8bzp3ceh6JdicC1D7zhKBU0j+yXHJUw4iVxdn429jikA9VKrVIlVsIWx
 fbZw==
X-Gm-Message-State: APuU4Z/dBuAshSPIl/H4REhi33rgLSWLOIvw/nl+xYGLWiIKbZg3hMDF
 4jyyze7/9SgchCKDQ+lQ2AL9Ci47Fj0Tx4iNFNsxABjUcRD+UmD49sBN7gYndEszy4BsPs3pszz
 CYOhlyarKFgUe9Kz1Cfq81+5eeACfRGs=
X-Gm-Gg: AZFdTZfrdGMts4ClN7vH1UrcZczqOV6sxuTMcNvZ42jHEhh/EQJtO7PAghRB/ItaWF4
 QcNiG00SqFJ8F7oDjQP05StXj/T3scUSWiNskxLIorFLDUR22CvS7D5wKl1gjc15Q983jQhtRnG
 wMjjjxlGj1fbem4ZA0eNUj00or0L32p/gECi2L9SWYIzBU+nH8xmh2z6Cw+P5xpdca/8ZMmo+mm
 ZjWM+WWxGh4cxXwzyF12C+uWdM6JDya1ucnRrIEgXys5yAOH0vcYuDU4hixWtSFiL1HwdVqE6FP
 GVy0d5vUFe3VZ0KPG/BD3Rmr5XgCFWoefsTb0aIrciidkCy6paWtTgzykJrcaRyDphYmdBxL6ei
 Nma2QxLozJLtX57MA6Hpm36uXIufP90nJSRTCid0Pa/eXp9PZ2/4ULIcyx/GCHuZsiXLyhxI=
X-Received: by 2002:a05:690e:12c1:b0:67d:fb7a:428c with SMTP id
 956f58d0204a3-67dfb7a4394mr19585035d50.82.1796108576895; Mon, 30 Nov 2026
 23:02:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-8-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-8-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:02:44 +0800
X-Gm-Features: Aa3M54q4fj3NggC5Wl6l_he6HSs8nCVWzePqOLVbJXSOfwL4fR5R2aLKst4jHgw
Message-ID: <CAEUhbmV0K+m5_vh26bXRU3KO+3DY15sbw2ULeMGBc0Ce=00JUQ@mail.gmail.com>
Subject: Re: [PATCH 8/9] hw/scsi/scsi-generic: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 1:16=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SCSI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/scsi-generic.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

