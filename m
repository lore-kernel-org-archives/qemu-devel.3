Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2446606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MKLvWwt7;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iVpwotid
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmMq-0001iV-JK; Mon, 21 Dec 2026 18:00:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xfmMo-0001iG-Si
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:00:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xfmMm-0001Fd-Ri
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:00:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797894027;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=TcXEfvfEy0sBlwrNBGtfISi6rYJcbMjjHrVRj3GMO1g=;
 b=MKLvWwt75NhmGHpf8Q3pdndrlaedhnstKA1Gtq44dJG/DIAHNGNfzdsXKWuLgMJWAMLYbx
 tVT6JfjjK+x0CqXRuFWcUUSbFdb+XsdNorchSCABnmdDg7Q5A+8zvncDgOdUKcuol91Lrb
 eXXAqjY8nT9HoL9bg65kfP9RwYZMRg0=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-199-OwsM0zAyNke-VDUT9kremg-1; Mon, 21 Dec 2026 23:00:25 +0000
X-MC-Unique: OwsM0zAyNke-VDUT9kremg-1
X-Mimecast-MFC-AGG-ID: OwsM0zAyNke-VDUT9kremg_1797894024
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso2807316d6.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797894024; x=1798498824; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TcXEfvfEy0sBlwrNBGtfISi6rYJcbMjjHrVRj3GMO1g=;
 b=iVpwotid7V3OyE+NpYdgT4gUaa2gEwquHzm+ZKcxFlDMAET23HIwo8LNagLZ7YdJJZ
 z+uZeX723EY9K/OMlEOBGjPV6IBv/CiFmElEagmVizbXaacRS194Wryth/ms1QlISlL2
 rFuKxUtXOAWGI2k+nidyywYDnDynrHAtH2KszUXQsHFrwsRIkoDi7cFdaQg5DyMHpi3u
 fT3WOHSGVPacRQkDk9VEwUbPVjVkQDPDAtGVTSAmF3ABYPc1+uCfsb6Z84x6/xCGrS5q
 sOIh7kaSiYVI311fnXN6zZ1L2POkQO2TAntbOBQLoBlgkXUS1z1sdTKmRDPbkdHQ9XON
 MoJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797894024; x=1798498824;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TcXEfvfEy0sBlwrNBGtfISi6rYJcbMjjHrVRj3GMO1g=;
 b=j0E3kaHMInpz2ZqF9QGJN7j0tnXc1wVFrDQNS2I4Z4d53QZ7vBA4T5XxqnHJ/OrNJU
 FYl3Yhsa5goVjFfa2orTpxkDS11Q5eaxUg3bPxnpV+IEeWq1ZvccrBpfz2d7qiqylScl
 HKQBpHtoY2vWgW3c1YnC+P9z7OOHqu/6bDrpT6PR38of4zWDobdfbHGKmpvCYQKwqkyt
 MITWoMu1GLeXwvRPcbb+rfUOPM7RRU8eXuKGgDsx7YnuLBRcjOkmcQXdXguwey72pcLy
 vx764ikItJNRYjHcairz2w42zCElLUtchRVAPEvlKNyGgUNjzpyPKbmfdornkZDIp5SO
 K67w==
X-Forwarded-Encrypted: i=1;
 AL+hErHGFfUXgM4njefew7vMn8XtrvhOjtB4Ltpx3Fw4R7QEDAwydRn3TFieWrdCmq2Ll/wUTWBR71g4f2oK@nongnu.org
X-Gm-Message-State: AB4q+uEWo4LMcMN8eS4Bnw1kPaNXuXrRWaH1vAOVD9FK1tiP/GEvKUQG
 HGKTpT8aIeR+ZZcVcLGWV8klL7kLXb18tzyMiTGS3fC9luUqIUZTUJSvIhO0M2w1bs+mHTqC+9H
 7uPrrse7vXxb0oVvVaSnHt0g/6HKH+eVk5AtnF47DDF0RN1EEKEKwkOj+
X-Gm-Gg: AZFdTZehjOmsPP1bY3OKue5Dbxp6z5vaUpVY9ilY3DqrWI3WHRcKGRhMXP0015T3WgF
 +3oTaJsbYHIdxzekZqdT2/ba0lLuj5Y4PawN5LMBDWrpBwxxh6BwBjMXHZyFCEJ7vmmQ5G0BB/D
 noQI1FjBCVgWyjRHUogvOd4rCqpIjn4kqPEYkzrv+N49crBjDQQ1OVawXdnOm1l5Mk8c/jCLVe5
 eDiAGAuH+4qwNQ2IIPGfJCSHkwTgYU4+dtgc8MLCT5u3yJfSrP3Q3Pr3LE/FQfIJjrTFTaKZ017
 zh0fzThYvFip6nfnwnfXXa35h05+hN/JAihBkF09aPElOu96xbpmeAJZnVeA1lYHTmmpp106YUZ
 bjo6vnk2WmaULF9jTRPOiDOO/Xe29pppvyQzewhHv
X-Received: by 2002:a05:6214:5911:b0:923:b451:b3f3 with SMTP id
 6a1803df08f44-9249fcd0f64mr7537406d6.42.1797894023292; 
 Mon, 21 Dec 2026 15:00:23 -0800 (PST)
X-Received: by 2002:a05:6214:5911:b0:923:b451:b3f3 with SMTP id
 6a1803df08f44-9249fcd0f64mr7536386d6.42.1797894022509; 
 Mon, 21 Dec 2026 15:00:22 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9247ca269d3sm55185786d6.19.2026.12.21.15.00.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:00:21 -0800 (PST)
Date: Mon, 21 Dec 2026 18:00:20 -0500
From: Peter Xu <peterx@redhat.com>
To: Richard Henderson <richard.henderson@linaro.org>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 QEMU Developers <qemu-devel@nongnu.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Rolnik <mrolnik@gmail.com>,
 Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: memory_region_init_ram_ptr() handling of sizes that are less
 than a page
Message-ID: <aymvhPhc1yZW6u1g@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <CAFEAcA_77DxGK-26Z6=qx0a88Zd0KQgFjKgJc2CgTmm-iOzbsg@mail.gmail.com>
 <CAFEAcA-o9DoPL1D0-S3hpB1bT6iSNgy4zm1VZRSjcjxHkmUfiQ@mail.gmail.com>
 <awW88uEaJ2IKp-nY@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA-PB-tPvdXc6ZMMhanN0fPi9uvGQ=XtM0h2+uxt-JnrSg@mail.gmail.com>
 <awXafWB2p8VuG_Qh@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA8-UQPdJ4na2EXfFff+Nw547nYVDfQcK-pjLr6ykW=ThQ@mail.gmail.com>
 <0e0f553c-6741-4808-a138-bda1d327cba1@linaro.org>
 <awcFy1y-_KEvnMgn@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <feef22ce-c7a0-446b-ad3f-622845bd69ac@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <feef22ce-c7a0-446b-ad3f-622845bd69ac@linaro.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 09:35:42AM +1100, Richard Henderson wrote:
> On 11/26/26 02:59, Peter Xu wrote:
> > Hi, Richard, please see the other email I sent almost the same time of
> > yours:
> > 
> > https://lore.kernel.org/all/awYEDAgvEbeVtrAW@zhexu-thinkpadt14gen5.rmtcaon.csb/
> > 
> > IIUC at least in current master, ram_device is not IO anymore.
> > 
> > Functional-wise, I don't yet see how the current code will change function
> > if we switch to using memory_region_init_ram() for the region "sram-as-io"
> > in for atmega_realize(), when mc->io_size < TARGET_PAGE_SIZE.
> > 
> > It should, afaiu, only set ram_device=true, but at least now it doesn't
> > really mean it's IO.  I also didn't see TCG has special handling of
> > ram_device=true.
> 
> IIRC it's the physmem subsystem and how it expects to handle stuff smaller
> than a page.  RAM is supposed to be in page quantities; devices can get
> packed into subpages.  So to have RAM on the same page as other I/O, you
> have to have ram pretend to be a device.
> 
> Feel free to experiment with this and correct me if stuff has changed.

I applied this patch:

====8<====
diff --git a/hw/avr/atmega.c b/hw/avr/atmega.c
index 280f613af3..45620a16a4 100644
--- a/hw/avr/atmega.c
+++ b/hw/avr/atmega.c
@@ -258,13 +258,11 @@ static void atmega_realize(DeviceState *dev, Error **errp)
                                     OFFSET_DATA + mc->io_size, &s->sram);
     } else {
         int sram_io_size = TARGET_PAGE_SIZE - mc->io_size;
-        void *sram_io_mem = g_malloc0(sram_io_size);

-        memory_region_init_ram_device_ptr(&s->sram_io, OBJECT(dev), "sram-as-io",
-                                          sram_io_size, sram_io_mem);
+        memory_region_init_ram(&s->sram_io, OBJECT(dev), "sram-as-io",
+                               sram_io_size, &error_abort);
         memory_region_add_subregion(get_system_memory(),
                                     OFFSET_DATA + mc->io_size, &s->sram_io);
-        vmstate_register_ram(&s->sram_io, dev);

         memory_region_init_ram(&s->sram, OBJECT(dev), "sram",
                                mc->sram_size - sram_io_size, &error_abort);
====8<====

Then I kicked off a uno machine with:

$ ./qemu-system-avr -M uno -bios ~/images/avr-uno.elf -serial stdio
VNC server running on ::1:5900
Program started!
LED Blink
LED Blink
LED Blink
LED Blink
LED Blink
LED Blink

So I didn't hit any issue.  The image used here is fetched the same from
test_uno.py in our functional test:

https://github.com/RahulRNandan/LED_Blink_AVR/raw/c6d602cbb974a193/build/main.elf

However I do not know how to reproduce the issue you were working with on
commit 9f99, because I tried reverting 9f99 and it at least also runs..

Thanks,

-- 
Peter Xu

