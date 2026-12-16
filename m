Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE0D606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GEnbYFSj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DheRYvn8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlXD-00024O-PU; Wed, 16 Dec 2026 04:42:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlXC-00022x-0Y
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:42:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlXA-0002Ta-E1
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:42:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797414171;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=1T4L4NTCUrc7X0ACsMxvbFo7sNZ9hivvr+FYvQG/o4s=;
 b=GEnbYFSjhd0w2stUC+eIS2Dl1qS4qKsJJRx47bMqHRIGe9Xi6oxrCwedUVAox5kdi/9+EH
 Z9+zXHLWCAWyyM1Ynn2JOo+/Mjp9kLC1MHTuGKChQ5eBgrBezw88c46ALjw+9NEs1dipyT
 RMpz30pBpIPwRPu0lXC2Nf9ZARCN2I0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-198-rUpMV2PAP5ifPlMmy0yPZQ-1; Wed, 16 Dec 2026 09:42:49 +0000
X-MC-Unique: rUpMV2PAP5ifPlMmy0yPZQ-1
X-Mimecast-MFC-AGG-ID: rUpMV2PAP5ifPlMmy0yPZQ_1797414168
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc2948c6a1so11862655e9.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797414168; x=1798018968; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1T4L4NTCUrc7X0ACsMxvbFo7sNZ9hivvr+FYvQG/o4s=;
 b=DheRYvn85NSWNvipwDluPXHHoNer2+LID5olknGjEJUdnG/9irujsEgRo8iJsv5iwK
 QMnRZlubgEB0lrwVvfPYuSK+jZiWkrVmzw/dtLP8NR8TEeUGops9w/smsd/De2m73T1W
 YS/GU2iizxUyv0tJIZYlubJR0CMi0H2/TblWo3hp2jI3QBdDxLbfrgXRcm4CvoG8tPVD
 qGDcyT/f7TD1RemUf6zP7EThFGTNHSKCNfTHnBQ6aT8oBe7PHcDGairNE4jdmLzkhe0p
 508T+oir3E0E4LCsssSlhDCy5e6JI928czfWKyOvPp4ZWQDF+rixcdW3MkZdlmxGmH8O
 I84w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414168; x=1798018968;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1T4L4NTCUrc7X0ACsMxvbFo7sNZ9hivvr+FYvQG/o4s=;
 b=sogtidYI/Bn5/VGA6vSslskDBpP/r+fMBTgGSRmIOWVNyLY3Hwmw00gP7JeGEUc08L
 I3TmvUt9bz+FOixv/y8EHRqK21A/gOwwP0nszI0ZncO8axiUUVaBN/DKn66qXJyWdEVm
 Udr1e7DiWXAZMWR0ZVAeVSUcWJM3EEsrQHlsu5/elyVAQoorHcmyCSx0rGY5g4TLRBx2
 xC7/Q0bEHTZoe0+pEsm+5yZRsZGwf51bwRtvi/z+3D2zlF/bmjdlE+eXgUU53mnGWIRK
 SP6Q85hutbNgcyohA77tOG6jMV9sJvs1iMc2DLBDVA6BQMFKydmWpsLot2V35rLadIMk
 j4Cg==
X-Forwarded-Encrypted: i=1;
 AL+hErGiVVzscdTowiPwc4IvSt/QIIHdkBoMFAou2KZ+N0/+S34J499G+O/T2Cvsb4Do0Capq6U2cWl4Wy65@nongnu.org
X-Gm-Message-State: AB4q+uFKANN3mJPndi91epVrmovHvSDwnjRuP+uG/JN3XV8ZtC9EVF/2
 szbHVm3UW4o2bAgaR0SWfVHRpT48N0yeOTsnYCg+CSnoxTQ2NE/oJI8DOf/bUXy4RJN9IigGO+Y
 sKxOfKK+YBequcL8+TARDR+LXp3N3iLsmFKLc/9mcmDJXg3nVmnfzUVy2++tKxCDWZKk=
X-Gm-Gg: AZFdTZc5nBsWwsXL573GP7dWjSjhyrE6zGrRzDEdf03k0ja5I+gAO78pLoHV5jKb2P+
 u/PArRzEVqyOOYpMnRN/JPEKFvsXNhonY9z/sT67ics29ekI+y3KBMJwjG3ILEKO1KgVvbOFt4T
 SFqlNfV+oabas3UHU5gjJRYc8aQm6hRwJXOTFJQBqOltu850fLseD8t9nAKtmaEndLzFbesvFZn
 JYnBUCr4r7Opvd6VJTwaalfjo4sOkyS1OUKvLhLIMGYVsAVu/nM1D7WOYrio7AyCQgWxytt2WNr
 xMhlObBgdATDXID8dgXGqUHkbO0aANXx1YXjXg1pRaY562Ai/4/jAdoKAv8bOXLTSACsK3IxKna
 3SgqntgwisdpujMmN1AiuhEM8xfwJrOQiyHD2vU+jzUErDfjPXp7RNM8=
X-Received: by 2002:a05:600c:3511:b0:4bc:21d1:6aed with SMTP id
 5b1f17b1804b1-4bd92e5defdmr38794315e9.24.1797414168464; 
 Wed, 16 Dec 2026 01:42:48 -0800 (PST)
X-Received: by 2002:a05:600c:3511:b0:4bc:21d1:6aed with SMTP id
 5b1f17b1804b1-4bd92e5defdmr38793985e9.24.1797414168132; 
 Wed, 16 Dec 2026 01:42:48 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9286e05esm33197295e9.1.2026.12.16.01.42.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:42:47 -0800 (PST)
Message-ID: <4191e258-066c-41f6-a4c6-f5283c4a1092@redhat.com>
Date: Wed, 16 Dec 2026 10:42:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/15] hw/virtio: Link transport and backend
 MemReentrancyGuards
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-12-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-12-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> A virtio device has two guards: one in the backend device itself, and
> one in the transport (PCI or otherwise) that it is connected to.  By
> linking the two guards, we don't need to be careful to always use the
> right one (with the penalty for getting it wrong being to allow
> through a reentrant access with possible security-important
> consquences).
> 
> A concrete example of a bug this fixes is that the virtio-balloon
> device uses aio_bh_new_guarded() to set up a BH handler, passing it
> the backend device's guard, which is ineffective at preventing
> reentrancy via the PCI BARs which check the transport's guard.
So we now have a bottom half accessing the same guard as the PCI BARs 
guard... what happens if the bottom half takes the guard, then the vCPU 
thread runs the guest and the guest tries to access the PCI BAR registers? 
Will the guest see blocked PCI accesses in that case?

Also, is there a possible race here now? If e.g. a vCPU engages the guard 
(prev=false), then the iothread engages (prev=true), then the vCPU restores 
false, then the iothread restores true. Could the flag stay engaged permanently?

Do we need to deal with the BQL here now?

  Thomas


