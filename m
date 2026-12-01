Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372EA606A32E
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJGdhLSv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO1a-0007UY-BN; Tue, 01 Dec 2026 08:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO1L-0007FN-M3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:35:48 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO1J-00087m-7T
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:35:47 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67da69e7c31so13194194d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:35:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132144; cv=none;
 d=google.com; s=arc-20260327;
 b=ZlectzBZh4Z8IjJ9vkGjkYUJcdKwSJbeEaAaK6zKpxnlJFkE1dYAc/iDrRkxPVscu4
 fM1u4x5JGhBOehVUjSQkB0KcrAf1sOVNub0clRykaoo7aEYRqk4QzBoC/iexw2cjqrny
 y6t6C2e/xnYeom20YAHthj/M46nw5XRweAFZVZ49wudSw2e5Qn0mnACc7yZsIrtfjBE/
 La/ceZFPGeNTPh8CZ9BekO04c52ZrUd2lInLIDkr+4Ih/W2/CXTixN180YI7Vu0Lb1d/
 b87FkA6BYEpqwXZkdGBIUv9Roz0+btfU2HnuAbBg7+PXNIDL3aTYdcM1Rr5DBRxlJznS
 50+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=V8U68lXUdUq4e3uuihZa8UXihx0ASmlSrLDGCAJxrhg=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=nlUjk1B+ljwIdtuFcAXk0rlq5/dca4f4ZnUatllHSyJRlafPwU/raAnq8cZjA/HY5f
 LvA8fkgHsIr96G/Nu30e7d0FRB2hd5MXCh6VHY3Xg3Kq//6WHRKWiwvQ05XCf0NOaL/J
 VUEvuZm+NCEgk5YmtoMiJvKHPuLIby14DGbHMPj0pArDL7BU2EJcHJLrizx9Rssm5kyU
 hlt31jEhE8cbiuVAnLAfRw/Cfd1TR4exDUe8+IruMxg4aIoXmTW4hgLCWYO/zXzIC7qO
 fEotO2nYbnrQtg8XRjR7epUaKEdmZoQYgNMRfhakLIwjWsb6IX+dFvUr364MXtp2rFmV
 gJYA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132144; x=1796736944; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V8U68lXUdUq4e3uuihZa8UXihx0ASmlSrLDGCAJxrhg=;
 b=wJGdhLSvfK2B6RFSSdQoZ9XuvhTrcCiWsu0K9oQqNUgdBUXEFU7l7hyYZa849ELT7F
 dc2cy/cPnU7Mld+4EhjhNyCBAcenRfGx1USmJ3JHvkwn5vzY6y7cinLBJ/9A2QXw6PBC
 MeW8by8N0ilqvIdMfdCLypMxJFpHt1YWBHGMi4OCnYV8HEgMxtc31+O6EjZuMMynMra6
 cpPD2HBb7i2t/UwAqBT1ugH0recrkITJTHR/a7phSA3p0lig58sdJRkZ7Z49ek2GtSXn
 Ldfof09AFDSsbQKnR6zCwLkdJO1nB/PbELN8r18NaEcPqMnxm75FPTAZZ+agB6UFANJd
 N8iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132144; x=1796736944;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V8U68lXUdUq4e3uuihZa8UXihx0ASmlSrLDGCAJxrhg=;
 b=Lj8n9x3fkd+oGdDIETNQFoN5xE961QS1MTGApQoizWXXvQNWYoBorFNzMIQoS924Jv
 sdcC99BSwHTTM2fnR3W5RCFTbQyUAG/7c1ypR/zDgubmXDWRMBWrRBXmbo/UVj8YNMuR
 jwDdcaWBic5sRO0zKJzrX3LdffI3pc24p5gbGpRu9MMsWFUFhrq58oHR7BzASLVHQjQT
 EpCs6GC/4VtWaZxBDrXdIiAnUTMaLvnQA7AHVQl/W61th199pzsPloXjphXE37e7ELgM
 e4wJAYPTyTvE4BC1KiBrIBkEu2/cSj7+3/PQyD1pEseUQZVkZg1c0vVzqNj/hQtoWbzf
 rSeA==
X-Gm-Message-State: APuU4Z8KKcLlTGAUbqshJLtqLNmRMEZAcIP3t+IdebI2fKrGx87b08X0
 gucBEWBueNahVlrM9FQGgAvaowx1Wl3KLefTEJ/L2/sXifUXvDQwNCMcLoiX6DNUiypncduqjwi
 oHk90P0Eji5TW3tgBb/yGcLGyYHLfKCY=
X-Gm-Gg: AZFdTZdVpcfRn7UlMZ5Iv3VoWDW9/JGih3U59ESFogHA5hsFYNAHa4kvd3pQLntR1wf
 oNW5KfggzVJbmT3n5sFzYlGZ3aJNbjC5nvRufx0CkZVnSwkUQhn4IWC1AH5Z7iaeR2HePbVh1HK
 biLTWj8BHAveUDDFKC0dM8/LABPYqBMfUH4J61TlzXE5bx4x7NrBMXoOeBhwC3zrCBJd4wQ8vVm
 AUZW0xn/Zl6qGQXBj2+ab46fbITq/DzQNqGFN3MRwwW41i5QQ7Ao8joWpH6cM05NX7ScUKakm2G
 oQXycsyZaV5b7CF0GfcbxraJqKdtzFBJZeizjLZrY3N2LTFRn8OYQ5F+I2ATSWdM69+vCmvAOlC
 jx9ENo0zp26BDXPuWy1oQz/kpoYzrQMlOR1yyJWBLvN3qvks601fZzXn2h4q4oYMYqCg=
X-Received: by 2002:a05:690e:43c2:b0:679:a42b:f0dd with SMTP id
 956f58d0204a3-67df42c46eamr11782428d50.14.1796132143951; Tue, 01 Dec 2026
 05:35:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-6-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-6-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:35:33 +0800
X-Gm-Features: Aa3M54pRjnWUpGmHSquLtHikgOifwz7KrUPa9mMfpiQlKUrrKihe6bQuO9MGFxY
Message-ID: <CAEUhbmV9dO4qLqt8ScETLUvcQUm+OBoY_Hj37y=SZjeK6QtzOA@mail.gmail.com>
Subject: Re: [PATCH 6/9] hw/ide/mmio: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb130.google.com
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

On Tue, Dec 1, 2026 at 1:43=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> mmio_ide_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/mmio.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

