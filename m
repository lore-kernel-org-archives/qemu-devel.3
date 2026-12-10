Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC24606A330
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UrPscOKG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qeHZCPpG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xblXg-0003AH-Vo; Thu, 10 Dec 2026 16:19:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jsnow@redhat.com>) id 1xblXJ-0002uS-Bj
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:18:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jsnow@redhat.com>) id 1xblXH-0002rm-N5
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:18:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796937521;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=V8qz/dcATs5ezuM2W8HNASXSUisTGjwUlqzuZWsEErs=;
 b=UrPscOKG/3a18+z8Q/IT4ZOAxY4qD7vhTeE0lnxmi+BQ/ZN0n6le/BokG6bkTEaem7hnzy
 4lXJngZIEDJXmFilnE4NgHmGHnhL/fCSXskEtCV/QsHOt/CoFZsKyhxw62YiF8ZWCh7/q1
 0yq4LcIap4IogETptEK/8V1BaSLrDhs=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-390-Rbgouo51P4C8W-7nqOhg9A-1; Thu, 10 Dec 2026 21:18:39 +0000
X-MC-Unique: Rbgouo51P4C8W-7nqOhg9A-1
X-Mimecast-MFC-AGG-ID: Rbgouo51P4C8W-7nqOhg9A_1796937519
Received: by mail-yx1-f70.google.com with SMTP id
 956f58d0204a3-6803d3bdd31so432390d50.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 13:18:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937519; cv=none;
 d=google.com; s=arc-20260327;
 b=stbj2SM2CXVzZSKDz/1g5xZkunbFaSHTW9sTxbprepW4r02l0MLJ4jlAQvF/PFBCfL
 WIzGwN6UgsJbcPnKjtQtNisjE4OUvSTau+h1JOTNSafnAR2iX4DTYowYvFiSmqor4Vco
 /+E5iTrZgi/Bnq8yKfrBl9vAL+DPgrA6z+vUDkyOqfQWusE1Z9a4VFQbcVSvGfJRojsl
 zEGDi5BXDJgbTwQ+L+y70KOmn+e54pWqHTqHJ1JgMVeUt7BEPwKTm+bLByAzLUDovecV
 zf74+d/Jr81+pLft+0/M2EBkXft0+ON6JVJUcE784R8vJRYqKe78Q8HeX04t6DMkcYNP
 6clQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=V8qz/dcATs5ezuM2W8HNASXSUisTGjwUlqzuZWsEErs=;
 fh=go4NSgLmhlpuQYPqyc69ZrNvlVNaUBrqKjNaP4h5Gug=;
 b=Uvx8I7i0QR5kLrXICZl8UAF7PmRRcgcXWiODXOLhijLzE3WC3MjEfaAR+0wd9a+rhD
 cifidRp/Ol7dSNUaYcYQdWvl84Itxelxf7V6YV/xd4yOyvf81eto6rDAWGCrTY+YLYdI
 aDyZx5kDodDUe8WV642G2AF5V/6HRkpOV4PEsGUIsd4BHggEn7l5MtpvyNVk8Zuf5iGK
 FleumU/ciIvMuFNVCnxW6yQaGOrIPg9oWlCnUCHc66GNRsTunu7zAZsDFmyiEhvaUF/R
 DwNFO6GTYSjzdSi+DsWTdMQrG32VZR2rKLs+kswtXyYamrp2qUo0HQeLMxlw3uxc4IIJ
 fmXw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796937519; x=1797542319; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V8qz/dcATs5ezuM2W8HNASXSUisTGjwUlqzuZWsEErs=;
 b=qeHZCPpGjNLwowwqRpDVHr7JwK1zOmbz14DPHIGZCPoc25AvA/+jwgtQ7rukUq5Lrt
 sHgtkU+pTdo9fcX5PgDkJYNXX6IRqkidnojrNKfIP95qf/DDpskZpoky3tAYNjsEdJAs
 dp4X9k4jv3p/a1lPGSEWulWe1yneCVLxdozfRzgXGBejKCXPVsl2UrfDThT8MhJeCE/1
 mN8J75lmly4kTlY6g/p35W3+M8NfeoZ2wnIt7Ppsp8CvaEEjp/Sa/G1cTOelcv/ctrYX
 EAniJ0bmwE5gMF2CzsZMWU8ef/HxT90KtvkRy5YiNQMvQoBF+jUaFphyKxGOxGqAr2kx
 +f3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796937519; x=1797542319;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V8qz/dcATs5ezuM2W8HNASXSUisTGjwUlqzuZWsEErs=;
 b=kjkUO2JQG3dkX/mCL1vwvpLBakf4QhOxJAtqzEE/QqBWp1ZYMQTPtwQGqRWzo2a3e/
 IN38B/K6zGrwCJweJQR0QyP9XMFB1cv1VBIf8lpOK4ZNufPUcDapN+tVfE3ni9qT8H5M
 9sZI3ynwevJWs2CO0WcwNHisvEuqV6OnzbhhksO8IoIsU6WKmRcMqzVEm/yiqsqbQ130
 vdW0OncNyJybLG1SLHHeik7UH2dPRZ93rLkyjEqdobiJcbt7NeWliJMXgWWFzVhDvId9
 qqoKVlFZWkFFBGELrJkU8/A12jJXvWLqmWQpcNJQQTgNw6vlVJKmlb0bDKfpZNIx4YQz
 bUlg==
X-Gm-Message-State: APuU4Z+FEb/SsxPLxNqTatPMeNh0kd+cuYqyTjqBc1iiikoRxTIHewvd
 jsrJuBlHldtH+6EijsJrJlJRU+20elg8y93XNIp1iE5+7sTs40HWHKSGtklyZtOSDui3GWH+IZs
 OUlSk1SccGYiG4BV2SqxuywPG6iLW3bpsdSKYYGSXY4M3XUpo8GX4+41S0fpJ7V7S5u7OQordC/
 ZLdq4xDqM02J4JTkRUCfS0fqVHK+G0viU=
X-Gm-Gg: AZFdTZd7rZ2b7XfKKpZs4oyeLSpLz7RApZ++fZtqFFbEhGYg7B2MudSV5xkeGyctX/S
 kULAh+Y6IQImpADQPwbOAhLoT7BAO7TC2V+sGKlyht/2VEMgyBctCbQ1P5A3pq4qN50q1FvhcUO
 nWMVR7PT7ddg8A7VGxvvEtPYC2ImzjJ+hxMHSWuGaabGGAh/0QN5WT6UVGG/CtpTxvvI63gCCNz
 VbgWlmE0BDCgxs3
X-Received: by 2002:a05:690e:4786:20b0:674:1576:d1a0 with SMTP id
 956f58d0204a3-6805018bdcdmr275776d50.76.1796937519196; 
 Thu, 10 Dec 2026 13:18:39 -0800 (PST)
X-Received: by 2002:a05:690e:4786:20b0:674:1576:d1a0 with SMTP id
 956f58d0204a3-6805018bdcdmr275768d50.76.1796937518665; Thu, 10 Dec 2026
 13:18:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109150753.1727674-1-t.lamprecht@proxmox.com>
In-Reply-To: <20261109150753.1727674-1-t.lamprecht@proxmox.com>
From: John Snow <jsnow@redhat.com>
Date: Thu, 10 Dec 2026 16:18:26 -0500
X-Gm-Features: Aa3M54oybMFg22TPH2-NxpQHP7A0EXTEhQusEuenpiJZjFOu4ln4YuoyszQq5_8
Message-ID: <CAFn=p-aYOcrt3GpPty9FDUaUwXx9hFt5B8N7Pe8y2uuqTmjnvA@mail.gmail.com>
Subject: Re: [PATCH for-11.2 0/2] hw/i386/microvm: fix initrd overwriting
 firmware data with 2 GiB of RAM
To: Thomas Lamprecht <t.lamprecht@proxmox.com>
Cc: qemu-devel@nongnu.org, Sergio Lopez <slp@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Ani Sinha <anisinha@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Jens Freimann <jfreiman@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=jsnow@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 9, 2026 at 10:10=E2=80=AFAM Thomas Lamprecht
<t.lamprecht@proxmox.com> wrote:
>
> A microvm guest booted with -kernel and -initrd and exactly 2 GiB of RAM
> can fail to boot, as the initrd ends up on top of the ACPI tables and
> other SeaBIOS data. With PCIe enabled, Linux then reports
> "AE_NO_ACPI_TABLES" and finds no PCI devices, and kernels that probe
> EDD hang. 2047 or 2049 MiB work fine. We hit this with Proxmox VE,
> where 2 GiB is the default memory size. Patch 2 explains how microvm's
> missing firmware data reservation and a heuristic in linuxboot_dma.bin
> combine to cause this.
>
> Patch 1 moves PC_FW_DATA to x86.h so that microvm can use it, patch 2
> uses it.
>
> Tested all combinations of TCG and KVM, the Debian 13 and Proxmox VE
> kernels, Debian's and a minimal initrd, PCIe on and off, and 1024,
> 2047, 2048, 2049, 3072 and 4096 MiB of RAM, plus qboot with 2048 MiB.
> Every boot found intact ACPI tables, started the initrd and =E2=80=93 if =
the
> kernel had the driver =E2=80=93 found its virtio-blk disk.
>
> Thomas Lamprecht (2):
>   hw/i386: move PC_FW_DATA to x86.h as X86_FW_DATA
>   hw/i386/microvm: reserve the firmware data area when loading Linux
>
>  hw/i386/microvm.c     |  2 +-
>  hw/i386/pc.c          | 14 ++------------
>  include/hw/i386/x86.h | 10 ++++++++++
>  3 files changed, 13 insertions(+), 13 deletions(-)
>
>
> base-commit: f71afb409a87c4ecd0f9d63a5963eb645dfab780
> --
> 2.47.3
>

Series:
Tested-by: John Snow <jsnow@redhat.com>

"LGTM" but this isn't my area, so I'm unclear on potential side
effects. This series fixes my microvm-only QEMU build when using
precisely 2048MB of memory.

I recommend this series for inclusion in 11.2.1.

--js

