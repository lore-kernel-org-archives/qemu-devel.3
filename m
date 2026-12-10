Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE0B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uf3jhlWy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XtzigWTz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xblTG-0001Ht-6D; Thu, 10 Dec 2026 16:14:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jsnow@redhat.com>) id 1xblTD-0001Hk-GT
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:14:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jsnow@redhat.com>) id 1xblTB-0005F5-M4
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:14:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796937267;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BuCnirP1pGsyGqQOcktQNkqHDEx+Sp/0Km6Q07dO1F0=;
 b=Uf3jhlWyn4qXMtvZZh+rDb3LqnY8RbCD+/zeaBbuBUvWScP3K+Tmx7Jay77KYf0nUs2WDy
 /o4peAQA/218k5HZyKfQxs/pvtYl1NONfNMdF6OaFymy75r6cBYBpnM9Y6ToeyERN4vcRn
 w+63U7vT5PmO7HCfUcNNDQ36McA/g0o=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611--oa4QJ-aNxy-znzglVtnCQ-1; Thu, 10 Dec 2026 21:14:25 +0000
X-MC-Unique: -oa4QJ-aNxy-znzglVtnCQ-1
X-Mimecast-MFC-AGG-ID: -oa4QJ-aNxy-znzglVtnCQ_1796937264
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-67c58f18a42so378512d50.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 13:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937264; cv=none;
 d=google.com; s=arc-20260327;
 b=ZlJjmidCFSNhfM2xz2KR+/LvbLlXe6xp027Y7bNCdy08SguhyHsNDUmw8l2u7Z8pOa
 NHnP3Z1PEmHbyACo3scjT/8r46eGmVyOQEPcuOudosGcgTzmwrp9UD5rxOteFaLQhLXU
 O8LHZEvUmhhe6fTILXnfoWGvp2jc1dsy7iZ8wODcQm34EapUGqXYzje9wHLjXP7OGo+0
 vyi9pUfsy9UxKSivneUHUY8UuHMzjZL85Tmzjft5tnh1jp2HjYeC5YDYvzC5Zy8njLFL
 DdsFEfeP8hfEXxE12HsxBUGIXA65GUwjn05A/Kw1A6FZ0cKFC/GbW7WVjbGk9ajSufMi
 2kwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BuCnirP1pGsyGqQOcktQNkqHDEx+Sp/0Km6Q07dO1F0=;
 fh=QIVe5rFSFqpBEObZOehqeE43qnxjyB47KXJWYQuDS+o=;
 b=AFL8gsSLoqr+xbtzUWoXhGqsoKaXnGAE6b9m+2jE9yZaSsdpxxX1ltvn5iZdrc667r
 H0uuASSLUwLvTaQi1RPwx4hDyLvhSoc9c9/hazgRaaklZ0bcBagL0lsFxj5XPbHHTc+K
 maM3JGvESrYy+NrHnlRR7wl5fnmshnVM0+4iS2n7h9g7iBTlpnF3pPzdu+2/QDujYSzA
 7tVYvChVP24dC3PEKDaCIybHe527p5Hu0txevw4JbL9cv8fIScFeTDbmKeLDg6foYVOy
 c/5/3nyMuHp7Oe/sK5L32doDnJLzCSsVRbrKUi3izSA4fU+nr3CgUWDksLyqWgUe50C3
 Bs8g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796937264; x=1797542064; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BuCnirP1pGsyGqQOcktQNkqHDEx+Sp/0Km6Q07dO1F0=;
 b=XtzigWTzc9Fpx0v7HUbBPOiGeLjo/pqarqk4upzpGUfHpUaqJDB9rU4LWyYv9Kw3BL
 j1Q3/odt6m148cMXQ3GRRBWqcw2ZNsjfVo6+lnEibXXsBq6ikeFLJOSFzibAP4Sin7wR
 phGxeF0uGuZOFTogX/4lFAxGu87I6uvMFvrzI3sy5bLmuSqArEK5SZGTI7rUNkf10P2c
 6EcGaLgPQergktSkqbqmMfZO6zHtADf/BS4r78BoAQvdkiwSE4Ciu5HYcN/Q5W/DiSFF
 tn0KWH6jt73TalpuZdi8xULQbz4o3sYXPb2A3EKRPKHB5ehTkG61Db1ryanMgPgpKQ1C
 VcpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796937264; x=1797542064;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BuCnirP1pGsyGqQOcktQNkqHDEx+Sp/0Km6Q07dO1F0=;
 b=t9h8KcHvgrrvNG7iRig3P/Mm2UcmMzoKZEg40IHeAppkmJGzXTL7OTdMG23H/rORkl
 6fafedR08H5XlU2HTvVR5IGa9k8RQ37HHehzMW0NN9a9ipJ2zqXIewaVXuiEHjSSXbST
 DVyZOnHopBKSyXN338Qo5DUBiACTM0U8iTYHrDNHH7Mni+LREgOGED2Kt6xj9+enAP4c
 RlpjIyd9T+8bgj32s2WXVzTWMUdUOVfhznBjz02ZAz/AgT1UFZINl2AQsQremGUyHawa
 Lt4YqAM8bKqtJb+D+7ZXn7wvb1sAN0aC/rAlyp1Pni6Or+lVMm4blEBdIFRlclEExlsY
 gSGg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2vi6vPTGLGUF6xYiZkexSOQ/N/kiXAQCFBqQpJQuHiALjgFnZIRAkndXYo0+RKlLVk9Cs1V7lgett@nongnu.org
X-Gm-Message-State: APuU4Z+EqRUkB02wBRMPvxOJdKwyKsZToyCd/+6x3/HMVy5D62nYG2Vd
 JjSdbpku1IzPAWP+yXysF7/hJRgPVuMpjqmN7cKk68QZdUWrEBh9xs5ho8/GnQ3ZIJuPO9xfPMe
 nSxZKmf+/ReY2Wdc+C2jOivJrWJ8FB5MXbtgyPa12yul6rztKItyooVsbQqhVcRBmpxH81HPFyo
 Ij7wg1t/MR7zno+TWGlXww9ulp91YKYdI=
X-Gm-Gg: AZFdTZeXxw8SiVoPTcx9aGTKwnBuwYjhafFRxo7Gp32svMgR14quI58ydq0+gEQya+7
 j7vS9vpAQ7JasUrdQLubY8vP1i//0qk4saeP5UaPXafj0cs3wkhskB1NAoHvusifPMztPAZ9v6L
 62059oEg1reRC2+dGm+RQoG/xdmb6GPHlGs2mzMRR2g2HgYoURoQvJ4+jF7ZozrAhZlzdHHd1i0
 2p95cBDEM1avFS1
X-Received: by 2002:a05:690e:b81:b0:67d:b995:a5b8 with SMTP id
 956f58d0204a3-6805009f8b1mr285516d50.36.1796937264259; 
 Thu, 10 Dec 2026 13:14:24 -0800 (PST)
X-Received: by 2002:a05:690e:b81:b0:67d:b995:a5b8 with SMTP id
 956f58d0204a3-6805009f8b1mr285507d50.36.1796937263740; Thu, 10 Dec 2026
 13:14:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFn=p-Z4txawwtJdzsXDQ6jQw_nLUUJZ_9W6e6LvQQqYXkeAMw@mail.gmail.com>
In-Reply-To: <CAFn=p-Z4txawwtJdzsXDQ6jQw_nLUUJZ_9W6e6LvQQqYXkeAMw@mail.gmail.com>
From: John Snow <jsnow@redhat.com>
Date: Thu, 10 Dec 2026 16:14:12 -0500
X-Gm-Features: Aa3M54rQ0YWS1EsFuUK-mR-IiL8UCG_ObC7rS997pm0cjo7u1i-r_GfaZpZP_RI
Message-ID: <CAFn=p-aQzg53LAoxncKetWp_LDidQ4xfFoxubX8x9obiCwjVkw@mail.gmail.com>
Subject: Re: ACPI boot failure w/ microvm and precisely 2048 MB of memory
To: Michael Tsirkin <mst@redhat.com>, Igor Mammedov <imammedo@redhat.com>,
 Ani Sinha <anisinha@redhat.com>
Cc: Jens Freimann <jfreiman@redhat.com>, qemu-devel <qemu-devel@nongnu.org>, 
 Thomas Lamprecht <t.lamprecht@proxmox.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=jsnow@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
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

On Wed, Dec 9, 2026 at 2:18=E2=80=AFPM John Snow <jsnow@redhat.com> wrote:
>
> Hi all, I've spotted some strange behavior that I'd like your advice on.
>
> On v11.2.0-rc3:
>
> $ ../configure --target-list=3Dx86_64-softmmu --disable-docs; and make -j=
17;
> $ ~/src/mbuto/mbuto -f mbuto.initrd
> $ ./qemu-system-x86_64 -M microvm -nographic -vga none -m 2048 -kernel
> /boot/vmlinuz-7.3.6-200.fc44.x86_64 -initrd mbuto.initrd append
> "console=3DttyS0"
>
> This causes a hang on boot, followed by a kernel panic 90 seconds
> later. Relevant lines appear to be:
>
> [    0.040411] ACPI: Early table checksum verification disabled
> [    0.040802] ACPI: RSDP 0x00000000000F5590 000024 (v02 BOCHS )
> [    0.041053] ACPI: XSDT 0x000000007FFFFFAF 000034 (v01 BOCHS  BXPC
>   00000001 BXPC 00000001)
> [    0.041661] ACPI: FACP 0x000000007FFFFE51 00010C (v05 BOCHS  BXPC
>   00000001 BXPC 00000001)
> [    0.042097] ACPI: 0000 0x000000007FFFFD00 30303030 (v48 000000
> 00000000 30303030 0000 30303030)
> [    0.042165] ACPI: APIC 0x000000007FFFFF5D 000052 (v03 BOCHS  BXPC
>   00000001 BXPC 00000001)
> [    0.042249] ACPI: Reserving FACP table memory at [mem 0x7ffffe51-0x7ff=
fff5c]
> [    0.042272] ACPI: Reserving 0000 table memory at [mem 0x7ffffd00-0xb03=
02d2f]
> [    0.042279] ACPI: Reserving APIC table memory at [mem 0x7fffff5d-0x7ff=
fffae]
>
> ...
>
> [    0.395489] ACPI: Core revision 20260408
> [   88.085263] ACPI BIOS Warning (bug): Incorrect checksum in table
> [0000] - 0x30, should be 0xFFFFFF8A (20260408/utcksum-58)
>
> ...
>
> [   88.348725] ACPI: Added _OSI(Module Device)
> [   88.348762] ACPI: Added _OSI(Processor Device)
> [   88.348767] ACPI: Added _OSI(Processor Aggregator Device)
> [   88.354227] ACPI Error: AE_NO_ACPI_TABLES, While loading namespace
> from ACPI tables (20260408/tbxfload-68)
> [   88.364508] ACPI: \_SB_: platform _OSC: OS support mask [006e7eff]
> [   88.368313] ACPI: Interpreter enabled
> [   88.368882] ACPI: PM: (supports S0)
> [   88.368916] ACPI: Using IOAPIC for interrupt routing
>
> ...
>
> [   89.824648] Run /init as init process
> [   89.991734] Kernel panic - not syncing: Attempted to kill init!
> exitcode=3D0x00000000
>
> Interestingly, there is no problem with 2047 or 2049 MB of memory,
> only precisely exactly 2048. Does anyone have any tips or hints as to
> what might be going awry here? It looks as if the DSDT table is
> getting malformed or mislocated somehow: under a good boot, we have
> messages pertaining to table [DSDT], but in the errant case we get
> messages about table [0000] which seems like we're parsing the wrong
> thing...
>
> Problem appears to exist in v11.0, v11.1. v10.x untested (Wouldn't
> compile on my machine.)
>

There's already a fix on-list - written by Thomas Lamprecht and
pointed out to me by Jens Freiman.

https://patchew.org/QEMU/20261109150753.1727674-1-t.lamprecht@proxmox.com/

Applied locally to my testing branch, this appears to fix the issue I
was running into. I suppose it's too late for v11.2.0, but do please
consider it for -stable.

--js

