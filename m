Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313A3606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sis1XK0M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNjs-0000qZ-1o; Tue, 01 Dec 2026 08:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNjn-0000n8-CL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:17:40 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNjk-0007Gl-Fe
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:17:39 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67dabd38cdfso12032201d50.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:17:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131053; cv=none;
 d=google.com; s=arc-20260327;
 b=SeLcu3UpRmgPNEw8oOYo/lKavfybMvFiRwb1E/SEzUizn7+T4WcllmriQspFNQCDmg
 XUBuFfOYvnW8374eCofTNJTRdt/USOOGza4Q9u67thh8ygGVABiUArgtrtIr4Lx07yow
 CywTHSvkjHQ9fPhub0422RDSsA/kDAjs+6o5/qPy+DqjzEGamYhPA5f/e1+14oAnk1Nh
 RjXxEXEsRDwYQ0rMCh63jjhuTeVtELf+HAbQFGFmGKUj6soH5rkFiGSWKgDFUccGoLJW
 TJZgTqO1iguRwX51EuNNjTIymO7OWRO6BG9drB9tWK194uvFFBz3Nl730G93+6RgQgIx
 E04w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=OlkKtSLdqLsUmXrT1ndd3B+mgXBIjB8/ry/CHb5cnzQ=;
 fh=03Er5UFBSSaYV/X1/954kt1Mcbrly8l7anp1dQY0J9M=;
 b=H3IwXZ5DobSrNmduTg9s5ozZpD8JYQNxLps9p1FlFMZUR6q4n2M834ycHcTFGSI2Ys
 QRXtEnckZLE7h6dCxaODTI6OyCxHOicY2OChcAhjqgQ7AOKtyvFd0XPrf+MXI2V1pOGR
 Xg8E6km+2F8WpPbGu/dEhXXsYWh2zNWIX7dhH80u07oWqtdJc+/aF3Muk0k/iQGN+3Q1
 +JQ9NB/dxxMIRsRuv5IK+qZKUc1fiSdbK9kwPPMttV9p7K4vL/xhSRiN46Y1XXq6SqDc
 KYqLY2Oe0hLE8Gmn2/btmmPS54ow0I6DzyKHwoLv0MR+N8aQqN+Dlk8V2CrydRk6f2W/
 K5jg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796131053; x=1796735853; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OlkKtSLdqLsUmXrT1ndd3B+mgXBIjB8/ry/CHb5cnzQ=;
 b=sis1XK0MpgxmIeD+J+GgPwIJ77r+UzEpU4uBI5aYaM3wOEn4OKMo7VWcEBV+SfjCXH
 16wcU1o4pwPQWPJ8Oz1OH2AduWKafpwwVxrE8znnV6YzvkDRgduewBBh2PWkOuG5TyJD
 YclRhh0phAf3Xv2KLmIQq6DFQJ512daCsT3xhkljFV33jTsxa+9BZSZLdyJfBrAt4Oz7
 JCA8wcxjNcweHYbII9rohV3cluDVf4ZerSVrWnJ8dmh5b+VMPhNGwXGjzzz/UTAkutf9
 9cbkoX231dNkvkPWBEfDpxLwE9U2F+7zIAHVRiMVJoSc76BXEpbdcoQw3jsPp9fyDoaJ
 pinw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131053; x=1796735853;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OlkKtSLdqLsUmXrT1ndd3B+mgXBIjB8/ry/CHb5cnzQ=;
 b=q1ypDKhWEi5ybTBHTywybIZaVmGkEvmmUVcYxIfS5fnXmCGVSg65uCQr3pJ5+k/h3j
 pZSjCI+mrwrhnid/6PNqoOE+d8woe5Q/HvIck+E30883Q4/QQggJGBlyr0lc6AHmtLC6
 QkjS9msMDXVmqkcKkCBZbc4wfsjW6qqwHdGuw5xMoNXgU6PICohtAwTh2gDeIkM8zYM3
 y8EuaTsHuLWedKs3zg/E5UgKPIrBrQzueG0K2B1JM31Krb+nDlDKZcYgmgkbbNSIbgJG
 Pj3C82yNkC9VRN3V4VK5Urugf0aYLnd0usYDyM5+WVtC9u27iMxhLqJy8Dw/yoDDeY/X
 EOBg==
X-Gm-Message-State: APuU4Z803rzzsv/9HCQ+Pq+o92w5iNifxu5nIa8wDghugFUKX81bqiam
 VmX/BxhjjFfEVc1qRLQdZLE/rCX/Vd05b3ozl7EgxPy/9ErkniUyHuxtrfQRKnl/ORrrsRhIaRt
 ynutqqqHb7uLxWNaMXLKO6+pzp1TFAEU=
X-Gm-Gg: AZFdTZdc7+cZWXNoKkzD1uoz7GE7FzLDTuOO4S26gaS8wzN2oxqWziGT/MYfUJaEfAV
 M8BwaVwE1J3lhdFl0wxqM3buwpii8lwxzSkxeXmoYpBZaOgbvhcHHM+WQEsEIBTkGRgHxK1q53C
 8Bh40/Qxv+XyOGLnCqk6NZ22gUk0vyljeDUAffaAC0TUi+ZnJUGVbO/lgl0FAbw1CQ9B24+YFWg
 LiEicAL0Aynl1OWADM62OawwgGxt9tJblRga60KRWd389lYlgdgXUo0bb0jKe5i4jP93ubqkIcV
 V67CI1Lp70LwK27HyNzpkfc1An4JfPe+3l7CyPELX8bFuFGF7N+iGBFMXhUnXsv8ZeRDbt2ICmm
 cwzO5VN1qz1Zx3EBZbvog7Pm2xX1ZIK5YajhtwyEQeAtxprAFOdyJvKmoqTOWkbQ3k3Fl+QL73g
 CGI/Bl1Ohk1ova
X-Received: by 2002:a05:690e:814:20b0:67d:e499:b2ab with SMTP id
 956f58d0204a3-67df4441bd2mr10631232d50.71.1796131053018; Tue, 01 Dec 2026
 05:17:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
 <20261130-acpi-resettable-v1-2-5595bbbfb066@gmail.com>
In-Reply-To: <20261130-acpi-resettable-v1-2-5595bbbfb066@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:17:21 +0800
X-Gm-Features: Aa3M54qf-UzQgFfmbXUI6JteVdJcs_-DKm1rkjXZt0rglduLEruqIjmBez2YD6U
Message-ID: <CAEUhbmXoYni8Q2wHGhsAEpcmpspRM1Hy5q-8+pNA_smmSnsNcw@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/acpi/piix4: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>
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

On Tue, Dec 1, 2026 at 12:49=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> piix4_pm_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/acpi/piix4.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

