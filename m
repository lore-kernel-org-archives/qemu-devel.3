Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0920606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BqkmSRf/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BdBuACPI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd0Pw-0003ei-Bf; Mon, 14 Dec 2026 02:24:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0Pu-0003eU-IV
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:24:14 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0Ps-0000HH-3Z
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:24:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797233052;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=jT1CiMq//fo+Q2qYIfzIGZixanW/crR0b8QOEbg5v4g=;
 b=BqkmSRf/Iv8ByRlSRqi8pRdD+hqq4gOTsKupqM9kCUNl63vfh+066H14Jqj2iaerlK6E8D
 X/QFroSkkqUIH/dejUk6nluyZSQB+UBSmIoyBN2bpj6n5FtFPqwXqVrMvf8tw6ULZ1oylC
 0rwxQi9Cv6Yy8xkXyHC4AajZfGbR1no=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-0s6LpCJCPQiah7H74HKj3A-1; Mon, 14 Dec 2026 07:24:08 +0000
X-MC-Unique: 0s6LpCJCPQiah7H74HKj3A-1
X-Mimecast-MFC-AGG-ID: 0s6LpCJCPQiah7H74HKj3A_1797233047
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a589b28bddso1529638f8f.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 23:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797233047; x=1797837847; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jT1CiMq//fo+Q2qYIfzIGZixanW/crR0b8QOEbg5v4g=;
 b=BdBuACPI01VTIvVNh7tPwoKJFWstm3P85NlKtHj00rvzuiMuE+uYqK/u7WM0qy6h0U
 qTkyn6rh1wjcWixK8LsOM4qS6MXN3RImlVl5bALk1JzOXSgVdMGrgj7WGLeWS1DJe9/t
 B/QCenQzbedMr1rz2+JKmIRWLky+Y1hQBlWbNQfANAJsqYPSXswsvM5RTpL9oNSgNzxv
 Sy+fJKx2KkMRzmRfejgbqGfKxVluG4nPN8jaGeNUYstWN1j4rrRLhxdfaHZ4Msl+tTIX
 zHwI4qK30rpTg9uv3Gkg4rzizMKgfZSsjZqMdsXzUCobEB+W/0MmSsNIqHhOLZMrGWLR
 +rxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797233047; x=1797837847;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jT1CiMq//fo+Q2qYIfzIGZixanW/crR0b8QOEbg5v4g=;
 b=mj7aygHvHlpZiDtanDqwN8DE5zuW5cdmgzHbxf33mPD4RBzGDPMJfOlgf+j0mhpu70
 J/Wq+k23o56SGvzFY0gs0TbzSx69SuCxBU1G/0Io0RK0QZVnX8MpVsMvSTZSaiSI6pll
 q1SeFJgSTJBpLAxMcRLSPp8r7RdqKct/5Yb57FglulCwgF2cvugvyESOOhFk6cUm+6Nl
 OWUvODFlX1fHsrkcc2LIioD9qEnVaO6UE9KusnAiJI/IE5epyT4UNkAAF3w9Gnypx+/s
 IK+uAB0khfCnNiyKwUrukShzyVko+YB8HAJKFVwpcblKyRyacXDKNjXWxMbl0GCfjcup
 6+Zw==
X-Gm-Message-State: APuU4Z8fnbliiDR+1tWEk5FVI69XKh60FfkZmqQABHWPZM1YbWwof+At
 bYfEqsqV3YxaTKUlt+nMAUr8icR8scSdkPV0tPuuXRKNLh81yQjcZuFdGvN2CyKyuV4v9AKWP2+
 IhLf9bWeklkG75kKPB2P8qvkqasrAElZcVnXn2edZg2DqG4+Su6SqoZuYQ+RFz1Nv
X-Gm-Gg: AZFdTZcIWNa6Vfq3gYTz4TUmEq/goTG94b8v4W5UOlmAhcCiBHDa+3/myPGldh3uP+/
 ukmmwGLqj2FcIcdurChEealI7PtWFjU31d3FHIeuUnvbTLwMoisYQU8DafTF8ltKFNc3joIqFZQ
 OOjm8BGTqjgJumOGxVEVW9zU2ub3l7F9yMdCcSZGvjpRTnFvRY+GsjpVY1MRoBdVMZq+dqZUjI6
 Ke3KF2d3XwsW135Wsr22nYq/tJUaCHs7jRV+oBeSol6nv6FmwO8hN8fcqCTddWqBoNXXIjwMi+D
 dNDJbPVLT0UgdHX6KTCl1pjvjhmbc/yUiZO3qDR4o8ERbsrA42deQOei+2McA4gZZgtmmW9l/62
 mdTybDu0e63mkj1LS4YfCeUvxpgM5+rkidBJJ71TyTC/DBJUptRU0isQI6bJlkuAc6Ejt3W8enC
 /JUjNvhfHQmROxag==
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id
 5b1f17b1804b1-4bc368a49a1mr86819555e9.15.1797233046864; 
 Sun, 13 Dec 2026 23:24:06 -0800 (PST)
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id
 5b1f17b1804b1-4bc368a49a1mr86819245e9.15.1797233046413; 
 Sun, 13 Dec 2026 23:24:06 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9cff1sm8216479f8f.42.2026.12.13.23.24.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 23:24:05 -0800 (PST)
Message-ID: <242cb268-3e6b-4571-b442-b882cb5122f3@redhat.com>
Date: Mon, 14 Dec 2026 08:24:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 2/9] vfio/pci: Move vfio_mmap_set_enabled() to
 region.c
To: Alex Williamson <alex@shazbot.org>
Cc: qemu-devel@nongnu.org
References: <20261109090625.908592-1-clg@redhat.com>
 <20261109090625.908592-3-clg@redhat.com>
 <20261130154718.53615361@shazbot.org>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261130154718.53615361@shazbot.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 23:47, Alex Williamson wrote:
> On Mon,  9 Nov 2026 10:06:18 +0100
> Cédric Le Goater <clg@redhat.com> wrote:
> 
>> vfio_mmap_set_enabled() iterates over BAR regions calling
>> vfio_region_mmaps_set_enabled(). Move it from pci-irq.c to region.c
>> and rename it to vfio_region_set_enabled().
> 
> I guess I don't understand the rename.  We're only toggling the enable
> of the mmap MemoryRegions.  The underlying MemoryRegions remain
> enabled.  The rename suggests a broader scope than what the function
> does.  Thanks,

OK. Let's drop this change.

Thanks,

C.




