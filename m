Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8F7606A33E
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aOX9NcCv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XmTWvFod
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbNBg-0002u1-9U; Wed, 09 Dec 2026 14:18:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jsnow@redhat.com>) id 1xbNBe-0002t1-2J
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 14:18:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jsnow@redhat.com>) id 1xbNBc-00042b-6K
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 14:18:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796843921;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=Eti2BmBoQkC4lFh0FlLMDKYuE7lnErMytcUzeKqZFxU=;
 b=aOX9NcCv5gmff+aYCt3NAswoUSYIcIhSGuPu6MjxtMdULHXByaAlcLwpFbhTOGL9Qpx0hE
 GN5426JhfR45vjDa4GvNtJBJ3SWCma1lq4nm+jl6Kv5m4a83be+wOwd0SlYS2ZFliRxIr3
 506cwY5xjrnipbV5Ww4L1aAAziY2Ly8=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-270-QNn5pWInO3eHxaZYswXDaA-1; Wed, 9 Dec 2026 19:18:38 +0000
X-MC-Unique: QNn5pWInO3eHxaZYswXDaA-1
X-Mimecast-MFC-AGG-ID: QNn5pWInO3eHxaZYswXDaA_1796843918
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-67dabc6d5dfso2056536d50.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 11:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796843918; cv=none;
 d=google.com; s=arc-20260327;
 b=IMF8YTZ8c3uqXYoZiYCE4E+jcJxBWjUzaY6Ckw1YZLEJxRtI59VKHDD5dgz3RbFBXP
 TOGw/fuuN2CMXn5frNjgyaAVtCPbNjYmuOnKgOGTSZFT/y7uMfhhixeu0C+dANaxVgxE
 db0fiEnC0zPzWb/4huimml9K4Mygu7HYXyxphnnPhcp/IL7iweXPzv19PjJXyFHU95CY
 ivrFgQcqGukHZummO5bGP1Je8pxvUb7DLgWVibexFk0BFBS0rGB4BoYi3dlc/TRxz58H
 3rK7WQGUVeWhqdxqFVMvoDsU/cpyudLp1NalHMEah8y4HzYKQ1Hysz0VmwbtXpxbxgQW
 ONow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Eti2BmBoQkC4lFh0FlLMDKYuE7lnErMytcUzeKqZFxU=;
 fh=KgbDjop+/kSVFbkQrPk02cJYi94fyf7zdPJ63SVl1ys=;
 b=YsA7o1n6mDCfHmClflGNeErD8DEfJUviU0tjoW4HJnu00ZR1lbD8RkhZNenVQuRB91
 LUbHZCL2fheV1ZwIt/dq5lV3ev7GwFOXLmPmI+Ao9rqfbXiVEaMLDK1x1n+pgmRYVEsF
 VAv5NSNAWJ6cokOXxlB09uoxBAxO9I/52jSyZ2v4N0P9r3EhgjNxJcDKfpVxZruwP/0R
 qcIcPzB320KJSbyMIO/719rfBdChtgbZe34R+rMX55uFqIpBdGCswNyt1N1FZvhJf2+p
 ruCBssBk157RBlxJ+KJJwiXMHku77xflgV1DIlLVw3uE7PkT7OGZN/QSUasXTaFhrB3W
 pJEw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796843918; x=1797448718; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Eti2BmBoQkC4lFh0FlLMDKYuE7lnErMytcUzeKqZFxU=;
 b=XmTWvFodyIp6b2v5xxg5i6fJawB+7hP0C7AxOTZMXVSqk5v6GmzNH38uxFplODRqZQ
 smmzKyBAgF0yKyX5xSF/sdm/pXNO4REwLiQzgJ77eQa/Dttyn7f/rW4mYzyteje3UA/2
 T/bY1ETh5HWzKb1IrplN5ZXYDL2B+0TyvQLKZfcemxTthQsOSA1nswc/qd+EjLwjP0yF
 5ZLxnwSrkP23kLt9FO6+YfiIbKjquEiAHvEbnQl63SCp26Z9Oy1SH0PdIPuq2e0glZIb
 sZJREacUCyV/juaDagGLeif0WO2s0HFaN/GKb6G2j5jaZKu9Lu5mxLbglM/UZq7xH0Fn
 dtnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796843918; x=1797448718;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Eti2BmBoQkC4lFh0FlLMDKYuE7lnErMytcUzeKqZFxU=;
 b=bErBr1w5ZM7Q2EBFiN62uj6z10o3LceZ72c/X8XgPjLEPV+IF8CxQu1sWQaeHf3u2k
 S/P8Of0zMazNAgDJgkvZyIJ2wP5TmNPEhfWeR2Fb/cAnxfTd3LDdo5FkplxVzwdIzDBR
 kclq8qykjJ60AXM14DGfSIrZpxKMAHQfClJxkjbpx8QFSyr50mVn3mxSP2mo/N8n7o6j
 lzEj+lgIYpV5MzyHe/mVpv95oGzPJc2KRqpXGh+8GhRFJ4Cez5YNCwiCJgpMGpiUwR8Z
 sRmt95KE4ZlFcwiK/kqyxWbVve0OENJcGhgalGkiqgaTvhzsPFbIN3c0UugN7wlr9xI3
 OmfA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3iax86BhZVOGxfx/JJK5s8o2GvllmUBN5QdsDg+rR0t9UQuuUXj+BocBgJvKkmQ686FNVSZg2myNc@nongnu.org
X-Gm-Message-State: APuU4Z8EVOX7aqXk8A+nitlLzdmbnZKFIbOlaAhu3tVG/UTyAKaszzZq
 Imi1ZIrRbuOH368sBD35JmgEXsoXd6Q+eEOxT05owjReRMd/45crld0JYZHz9kzFE3XSP7W3wo9
 R9rRDGk0ektoNNzDUo+ult9eaiBDLgRnq6aPJwMmvl6pvciCP7JPiDOdpeNC0WoJqQkZCFFY1Z0
 FWLImfsb7nvTGTAZvIl6ysAfXwYIOjPOk=
X-Gm-Gg: AZFdTZefxQ1aUESpmkHR/t4f5v6MgmGfdMynOVcHWVGabpHsWxcw3AmWBZ+i+jX2vGz
 hv5Q+XyuCR+ofyTpmGOjWmLHtN7WoCgKXzt34Lz3GZUu2uic96A1Lxw1Q2bL8aeEHUGGBYwXEo3
 InDYLP2y+WPHyxFCCN3G+pAzum7hzENpUm4Qox+h2cICwS3gzaZhW969M8+kFKeDOuElajDimUz
 cKZ8QMsjX1/PB3L
X-Received: by 2002:a05:690e:150d:b0:67d:bdcc:4246 with SMTP id
 956f58d0204a3-6802db178b9mr1325144d50.46.1796843918248; 
 Wed, 09 Dec 2026 11:18:38 -0800 (PST)
X-Received: by 2002:a05:690e:150d:b0:67d:bdcc:4246 with SMTP id
 956f58d0204a3-6802db178b9mr1325134d50.46.1796843917813; Wed, 09 Dec 2026
 11:18:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: John Snow <jsnow@redhat.com>
Date: Wed, 9 Dec 2026 14:18:26 -0500
X-Gm-Features: Aa3M54qitHU7mGtz8VW2L7BIWIn7YauKm-ek4l2lUJwaqxmGWKrT3mngEcgrJ3c
Message-ID: <CAFn=p-Z4txawwtJdzsXDQ6jQw_nLUUJZ_9W6e6LvQQqYXkeAMw@mail.gmail.com>
Subject: ACPI boot failure w/ microvm and precisely 2048 MB of memory
To: Michael Tsirkin <mst@redhat.com>, Igor Mammedov <imammedo@redhat.com>,
 Ani Sinha <anisinha@redhat.com>
Cc: Jens Freimann <jfreiman@redhat.com>, qemu-devel <qemu-devel@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all, I've spotted some strange behavior that I'd like your advice on.

On v11.2.0-rc3:

$ ../configure --target-list=x86_64-softmmu --disable-docs; and make -j17;
$ ~/src/mbuto/mbuto -f mbuto.initrd
$ ./qemu-system-x86_64 -M microvm -nographic -vga none -m 2048 -kernel
/boot/vmlinuz-7.3.6-200.fc44.x86_64 -initrd mbuto.initrd append
"console=ttyS0"

This causes a hang on boot, followed by a kernel panic 90 seconds
later. Relevant lines appear to be:

[    0.040411] ACPI: Early table checksum verification disabled
[    0.040802] ACPI: RSDP 0x00000000000F5590 000024 (v02 BOCHS )
[    0.041053] ACPI: XSDT 0x000000007FFFFFAF 000034 (v01 BOCHS  BXPC
  00000001 BXPC 00000001)
[    0.041661] ACPI: FACP 0x000000007FFFFE51 00010C (v05 BOCHS  BXPC
  00000001 BXPC 00000001)
[    0.042097] ACPI: 0000 0x000000007FFFFD00 30303030 (v48 000000
00000000 30303030 0000 30303030)
[    0.042165] ACPI: APIC 0x000000007FFFFF5D 000052 (v03 BOCHS  BXPC
  00000001 BXPC 00000001)
[    0.042249] ACPI: Reserving FACP table memory at [mem 0x7ffffe51-0x7fffff5c]
[    0.042272] ACPI: Reserving 0000 table memory at [mem 0x7ffffd00-0xb0302d2f]
[    0.042279] ACPI: Reserving APIC table memory at [mem 0x7fffff5d-0x7fffffae]

...

[    0.395489] ACPI: Core revision 20260408
[   88.085263] ACPI BIOS Warning (bug): Incorrect checksum in table
[0000] - 0x30, should be 0xFFFFFF8A (20260408/utcksum-58)

...

[   88.348725] ACPI: Added _OSI(Module Device)
[   88.348762] ACPI: Added _OSI(Processor Device)
[   88.348767] ACPI: Added _OSI(Processor Aggregator Device)
[   88.354227] ACPI Error: AE_NO_ACPI_TABLES, While loading namespace
from ACPI tables (20260408/tbxfload-68)
[   88.364508] ACPI: \_SB_: platform _OSC: OS support mask [006e7eff]
[   88.368313] ACPI: Interpreter enabled
[   88.368882] ACPI: PM: (supports S0)
[   88.368916] ACPI: Using IOAPIC for interrupt routing

...

[   89.824648] Run /init as init process
[   89.991734] Kernel panic - not syncing: Attempted to kill init!
exitcode=0x00000000

Interestingly, there is no problem with 2047 or 2049 MB of memory,
only precisely exactly 2048. Does anyone have any tips or hints as to
what might be going awry here? It looks as if the DSDT table is
getting malformed or mislocated somehow: under a good boot, we have
messages pertaining to table [DSDT], but in the errant case we get
messages about table [0000] which seems like we're parsing the wrong
thing...

Problem appears to exist in v11.0, v11.1. v10.x untested (Wouldn't
compile on my machine.)

--js

