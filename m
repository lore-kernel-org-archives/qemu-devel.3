Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FB6606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fh4cGdVS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h50Gz0sm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfjKR-0007fU-Uh; Mon, 21 Dec 2026 14:45:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xfjKA-0007bt-MT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:45:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xfjK7-000462-0T
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:45:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797882325;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=TDApeWDofcHisiwNWvOJZe+HwMeDHFs4NZileugqar0=;
 b=Fh4cGdVSbwAZeYwvViE7F2x4mINOCM6TP3jc1TGxiTW4RUf2G6cd3C5UNWW20fEXZJE/hs
 9fMA2rK0J6k16L5cmdD0Sc7Q9MS/3L0sftlvvuvyvMs9YzUlO1HtF8851XHdOkoKvCEBGu
 cpCZ5ibBfnYYiArQSuGpYuo/SWrOySs=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-328-F2bEmQ1wNy21kDdPRd4alw-1; Mon, 21 Dec 2026 19:45:23 +0000
X-MC-Unique: F2bEmQ1wNy21kDdPRd4alw-1
X-Mimecast-MFC-AGG-ID: F2bEmQ1wNy21kDdPRd4alw_1797882323
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94e82c0d587so821492385a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797882323; x=1798487123; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TDApeWDofcHisiwNWvOJZe+HwMeDHFs4NZileugqar0=;
 b=h50Gz0smFWhb0v9/m4A/jmN9GkGMq1NnwpmOjSm2KsWBGQIl3aMVSDa/Y8Z1GWgST9
 Or1zClXNqXcJUTqcmH1TQINonIGQZEL2/rH3kPB7HlwQoINFFo5MOycsvK+5arJE8qDA
 t+HXntbMYsXnTOEBiX5sEtNTAtubC2BRfFibHZPe3FO6+pJT80PwKafWVp1k1NdlG/kh
 GvpSnODDK+0a6v8S2IzvLj6NU8qdJpbDUPEMMbp1O8KdWhNzgX6GW5iviWihyA4L2SHS
 AFjt+BJVh/QEFXJTMteMJqmlV0acj10mqRBrSwNxkeCDItA2WFRMhvoMvQt9Kx9la2tN
 rOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797882323; x=1798487123;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TDApeWDofcHisiwNWvOJZe+HwMeDHFs4NZileugqar0=;
 b=CbRcZygSLe/jxdo6ZPjtKEHdV0+6Iv54RHCLu4zLhsqWqoU6QPeTc5WlV2kjPA3QYJ
 hFb4V4Y7zUJxds6Wy1LyO/SyULXFib4rpnG3L43/SCy3eH/zRDXncHjYXjK8rN//cl2M
 XOGYTLcvQXqtjRHc0skqKli/UT/aGhvNdkDVxM7xXrDrCSfFYjnnG3ZCDDPvVj2qKfFr
 APAtWHq44y6iRBIzSrBdKUmWBKzEDXaJgIfYyM5PF4HNZjKLjMV/6slTzVB4isxqcdRQ
 vhncxVKvWqH5K0PHTV+T5UpBHAvJaZrIZH/E+BrjiSKIwwpNlP2bMXRjU8IwpxrM2IpO
 p+6Q==
X-Gm-Message-State: AB4q+uFwBrtAxs86oZ5xGYzOefTXXG3pxy9QOo3mY/jYLqWmxI1iA4GM
 RivnUdxG2lqFG/hP9fnhWWEws765qGVChAajj+poLDeJv9IwO1vqv9ZnZCiKBzB5GVJh3N/jCXJ
 Cno0v7NbaKH4xskh8ztUivrlOvJ8w7nsbCDwamQSsBUVCQglVoszTkoYcIl31p+qA
X-Gm-Gg: AZFdTZeeCXDfdZpTA9fKPO69zh73qcB+hMen1WVyOxsmcLMUX6QzZGS2sETKzd7Shlu
 9zS+NXuG1PC2cVPcj68CFcBAUQKfWqrc1d0xS4Z6tVknR0YIbVWUSUVvYXTwYW4gRPMJLVCvr1Z
 u5T1Aj1b4LTYJ6E1CB6TCg5UsZYLDtxS/MsMkaYjF0eighGMFH0E32ChhyA8HAaw2fDv+RKpH5O
 k2RGWn2WnE/pFcJBgvyMPxw0Tl+8C96gnAU3LrEvIPjEe+qApUBze3wXfYq3hZDkbs0OyrTpBBK
 M9TXr9Rvn/FhpKhD+Lj0yBVwpzxSxdSYWXO/3jyXVXNpt86HQLZIhvejl+IooOOei9k8twJ6OY/
 qfq2cIiRCaBlffX93eMsHtAIWC3vbqT9JoBBvX96AFTMbVFYu1f51vzE=
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id
 af79cd13be357-951dcfe165fmr1635369185a.35.1797882318042; 
 Mon, 21 Dec 2026 11:45:18 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id
 af79cd13be357-951dcfe165fmr1635363685a.35.1797882317418; 
 Mon, 21 Dec 2026 11:45:17 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dfbf101csm636161485a.32.2026.12.21.11.45.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:45:16 -0800 (PST)
Date: Mon, 21 Dec 2026 14:45:15 -0500
From: Peter Xu <peterx@redhat.com>
To: Jonathan Conder <jonathan.conder@canonical.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH] system/physmem: increase memfd-backed RAM alignment
Message-ID: <aymByyJK1va6mlkv@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261111223257.86432-1-jonathan.conder@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261111223257.86432-1-jonathan.conder@canonical.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonathan,

Sorry for a late reply.

On Thu, Nov 12, 2026 at 11:32:57AM +1300, Jonathan Conder wrote:
> This is a VM boot optimisation for Linux systems with transparent huge
> pages enabled for shared memory. It shaves about 1.4s off a 13s boot.
> For nested VMs it reduces a 22.5s boot by about 4.6s.
> 
> It applies to VMs using memory-backend-memfd, which LXD uses by default.
> Other backends can already use huge pages [1], but the memfd backend
> only will if allocations are aligned correctly. This patch fixes that.
> 
> A drawback is that pc-dimm devices need to have sizes compatible with
> the new alignment. I could have limited the change to x86_64 + KVM only,

That part you should spell it out, I believe your patch almost reverts
8360668e6988, which will re-introduce the bug that wanted to fix.

Said that, I'm not 100% sure that we should check mem device sizes against
its alignment, maybe more suitable to check against its page size when
available.

The other thing is I found anon is already broken even for now (if we say
your patch will break 8360668e6988 again):

$ qemu-system-x86_64 -display none -m 1G,slots=1,maxmem=2G \
  -object memory-backend-ram,id=m,size=1023M -device pc-dimm,memdev=m
qemu-system-x86_64: -device pc-dimm,memdev=m: backend memory size must be multiple of 0x200000

But still, please spell it out if that is what you meant to avoid people
digging.

> which is the only configuration I've tested. It's already enabled for
> s390x + KVM. But I think any system can benefit from using huge pages.
> 
> Disclaimer: I found this issue with LLM assistance. It located the part
> of the code responsible for alignment in the memfd backend, but I typed
> out the change myself.
> 
> [1] https://linuxcontainers.org/incus/docs/main/explanation/performance_tuning/#virtual-machine-memory-allocation
> 
> Signed-off-by: Jonathan Conder <jonathan.conder@canonical.com>
> ---
> Tested using the following script. It's AI-generated but I can vouch
> that it does the right thing.
> 
> To run it, build QEMU, download a Debian image [2] and set
> /sys/kernel/mm/transparent_hugepage/shmem_enabled to "advise." Any image
> should work, provided you supply any flags it needs to boot properly.
> 
> I ran it 3 times per configuration. Results:
> 
> Before (bare metal):
> boot: 13135ms 12918ms 13046ms
> huge pages mapped: 0 0 0
> 
> After (bare metal):
> boot: 11694ms 11647ms 11687ms
> huge pages mapped: 264 269 265
> 
> Before (inside another VM):
> boot: 22528ms 22232ms 22327ms
> huge pages mapped: 0 0 0
> 
> After (inside another VM):
> boot: 17498ms 17677ms 18085ms
> huge pages mapped: 265 271 266
> 
> Reproducer:
> #!/bin/bash
> # Time how long a VM using memfd-backed RAM takes to boot.
> 
> set -eo pipefail
> 
> build=${1:-build}
> image=${2:-debian-13-nocloud-amd64-20261103-2651.qcow2}
> 
> huge_pages_mapped() {
> 	awk '$1 == "thp_file_mapped" { print $2 }' /proc/vmstat
> }
> 
> fifo=$(mktemp -u)
> mkfifo "$fifo"
> trap 'rm -f "$fifo"' EXIT
> 
> before=$(huge_pages_mapped)
> start=$(date +%s%N)
> 
> "$build/qemu-system-x86_64" \
> 	-accel kvm -m 4G \
> 	-machine q35,memory-backend=ram \
> 	-object memory-backend-memfd,id=ram,size=4G \
> 	-nodefaults -display none -serial stdio -snapshot \
> 	-drive if=pflash,format=raw,file="$build/pc-bios/edk2-x86_64-code.fd" \
> 	-drive if=virtio,file="$image" \
> 	-smbios type=11,value=io.systemd.credential:firstboot.timezone=UTC \
> 	-smbios type=11,value=io.systemd.credential:passwd.hashed-password.root= \
> 	</dev/null >"$fifo" &
> grep -a -q -m1 'Reached target .*graphical\.target' "$fifo"
> 
> end=$(date +%s%N)
> after=$(huge_pages_mapped)
> 
> kill -KILL $!
> wait $! 2>/dev/null || true
> 
> echo "boot: $(( (end - start) / 1000000 ))ms, huge pages mapped: $(( after - before ))"
> 
> [2] https://cloud.debian.org/images/cloud/trixie/20261103-2651/debian-13-nocloud-amd64-20261103-2651.qcow2
> 
>  system/physmem.c | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)
> 
> diff --git a/system/physmem.c b/system/physmem.c
> index a7300bb9d9..758469bb3a 100644
> --- a/system/physmem.c
> +++ b/system/physmem.c
> @@ -1730,11 +1730,7 @@ static void *file_ram_alloc(RAMBlock *block,
>          return NULL;
>      }
>      block->mr->align = MAX(block->page_size, block->mr->align);
> -#if defined(__s390x__)
> -    if (kvm_enabled()) {
> -        block->mr->align = MAX(block->mr->align, QEMU_VMALLOC_ALIGN);
> -    }
> -#endif
> +    block->mr->align = MAX(block->mr->align, QEMU_VMALLOC_ALIGN);

I still question if 540a1abbf0 should use psize as mentioned above, but
requesting to look at that will enlarge your work.  One way to make your
change landing faster without breaking anything is if you could avoid not
touching mr->align for now (which is kind of "abused" imho in qemu for
other things, that needs some careful look separately), but only change
what is used later for qemu_ram_mmap().  That's trivially safer.

Thanks,

>  
>      if (memory < block->page_size) {
>          error_setg(errp, "memory size 0x" RAM_ADDR_FMT " must be equal to "
> -- 
> 2.43.0
> 

-- 
Peter Xu

