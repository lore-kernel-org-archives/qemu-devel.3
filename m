Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265C1606A33E
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOQ+142l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHdh-00081K-OD; Tue, 01 Dec 2026 01:46:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHde-000814-MV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:46:54 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHdd-0003AB-80
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:46:54 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67da69e7c31so12767978d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:46:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107612; cv=none;
 d=google.com; s=arc-20260327;
 b=d32DaGcWVIggJlVj+iXgWLWjJzmb1PpREG+pnveM1W48LNqNc2wCKH+VerUmAWnttI
 zmFdGROflunLeD4NYOa91cnW0rUJVkA3kFnDm/oC2YBWyB3grevYZGMd7SRvNTSvJaIX
 cBy8wXxP98x5UhU8NCjRt+VQ/2fw3kKQD0CxUKeM7LyhV2Rj419eOR6Sn8LIjueSxgni
 Po5MZez+skD4kw+2HoelH2oDprAjDmDr3esN1NRahv/ZT8sWnc9lInf9Rz/PfAJr0e+B
 BqBvPVrv9KRuumj5O8OKB4UBQvwieCr1vMfFJirqK5Pirf7/pwRXZUoM7AkyQxmF/hPx
 l5ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gQ2WIr584lWi+hwdc/EBSB6IPdWz7RQxcPOpQH6S52g=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=JnJQmQgd5BrRl7jKukGD1xrk7Cpw9lOuOtuaA5wf11kLE+Ighzz2vixWhTJUTbOV3m
 BAuTDiDnQmctkBIUUsAjyg5xDGhrei6GeCLaHoDn7eApiBWUYoX7DDUebq8TgjtC7fur
 wGT2qzCi1MHv8+QMNORyh7GCMp/Plibznhyx3+47PthdPdAnbAsZ3yJSlMj35gMXH2Io
 28lUNgrpHfn3SvnhRKJrKWVvGTmE2BzabMRVjad1fsj4Tdb/S3C3KOHVx4ro7t3Ipxzh
 hdvnmWuN+Ttoe8qRimhRrxqumUIi5r8yEBb8+3iHDUYeP425PlIm3+CZkEjVMGIBa/lo
 rh0A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107612; x=1796712412; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gQ2WIr584lWi+hwdc/EBSB6IPdWz7RQxcPOpQH6S52g=;
 b=vOQ+142l6oNDO93RbbA+NR2gN1J/LXq7GVMWMfdoAjs0OPi8/6y1OgS3ZJtcsWVTMx
 WG8l4ufzx8e/Br1xjfKXyy8RTxyUkXehhQ3rLnRqd8XWpcR/hBajU30eMayaZWmhE8mc
 2RZjxfo7EOUARz0gJLTigCXsRKB0po2UB0OqNor9XfJsKVQcRTHy+K+natOnB8JRTm3h
 4AzuY8IlaOcTjnxkG/8J6GQ2BEgAaq8KIUVN12E5YFvG/wk1L93jNl0hae4WDCcUaMLx
 lhO+H1Z/LGOAMWcSp6G9Q0kJfoZmihzETQSpu+2VJ8k6/gNTMxY0iEWzvjGnuD1qIOBV
 5UyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107612; x=1796712412;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gQ2WIr584lWi+hwdc/EBSB6IPdWz7RQxcPOpQH6S52g=;
 b=VH/SOGOEUIP5nxKu/bYujDYvqPo6h8ZaOQE7h0UHdiWhHC6qzMI/U/724wCU5BTU8L
 6cZvKofBqkxRh4EC6+6IQjLuvuUSBgM6nb6o0F9HnuZWZWVMipNyf1cHB/55aCg1y1ro
 RjnseEjc/FbCmjsLNBm/iPZzknQYhQaL3aGgecmlIpkj3G2apDKhSm7TwF5xz57fU9vu
 B1nYW1ll77XnahVDmw6o4WY1AplLLodTzHB+rnrIawT7ROyLrkMkqJzTzHuA+7eLfzqj
 iIssO2SGzfMD2Y6V8/QHOBWNAqSBqL5wJifLvkdx1FmfvR6X75cxzqBupn6c6DmVDycI
 Qc/A==
X-Gm-Message-State: APuU4Z+NYHGHJalYa6W4RKjAxxeY075DoJL99P82Ss0mHzY5VTKZ7BYK
 b9ohksmVSiFsxNHB6Ki2/u0kTrOzJICxTH+tqw2EHnX4hRw9PaNDskNHGLVcjUVAWof0pQpHqP3
 dCPm+gIq8YFe1B0rWCl/1KXI+U2DeV04nWdwCDtjcBw==
X-Gm-Gg: AZFdTZdq9LRS9zksM5i8ZRM05XUQwDEjGON3DdwJRKwRoGukX55CcPqH1rBAnlWLhDW
 SOCsp8q3ZwBzxZb5AKWOx8suNWPN59vA6VSI12q9ICm3ABNc1cGNndMcLRy5761OEU9g2Nov5l0
 ocko6PbhQpJ6Uy6HTvzIVqg3TiI0rMt6Wqlkp3jsDCp8bDO8WewLOSNbi4sZ0euaU/ZpNru5vit
 0192jMJASnEaJ77aYbNj/Ssu3UldR7YgfX1w8HPvo/JRBIoEpArthCDyOx1Gk9cmM2suCe6pIL5
 d0IzeBLK0r0OTSH7Ol6g0z10o2k9d4GPb2XlJXa2W71Afy8H5uj6voNH/Wuc6gIh8PiQItSznxO
 e6WqhE1JgajiwnTB/gzEuQ517Y+hiC03bR7sHeL4W+N6fnSspWjpbYJObPrSlqWy2xGE142QlQn
 Xhkke66TrEqFyA26iX
X-Received: by 2002:a05:690e:d4a:b0:67c:2421:f2b2 with SMTP id
 956f58d0204a3-67df42c46dfmr16022138d50.6.1796107612025; Mon, 30 Nov 2026
 22:46:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-3-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-3-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:46:39 +0800
X-Gm-Features: Aa3M54oRtfbXI-YFJiqhvW9I4LQtpIwjHFOu3MHMI-zQH1rvH2l1h4QzeA4xMGg
Message-ID: <CAEUhbmWxpji2TyTi7PBZ_cp=b4v4__h=46Bz_j4AZ5Dz_LgG0g@mail.gmail.com>
Subject: Re: [PATCH 3/8] hw/audio/intel-hda: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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

On Mon, Nov 30, 2026 at 11:49=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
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
>  hw/audio/intel-hda.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

