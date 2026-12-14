Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8039606A68D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DSVCiIOn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC5OsH6z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd40i-0006Ak-BF; Mon, 14 Dec 2026 06:14:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd40K-00069J-9a
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:14:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd40I-00010E-98
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:14:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797246840;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=yMUvN63YvT+GEneWUg7GT4dzQYbX6tvorSdIfQayjQU=;
 b=DSVCiIOnc9wprOqv68EBg4Bd+Nc9WrjXm6KtMLHUXfjSVxorJrrKyprVnQxI2xcOwncrXG
 4USVJIuY8Ut2jufP4JXswqkUimO3A7kOUWb3a4/n2z84PtsZQVIxMtZLP+I0Igt0L7UStd
 cpxdq5jcsqnWR7nJ3hCanc6+NN9D0w0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-473-rVUJpBFLMomBP7eAxe-npg-1; Mon, 14 Dec 2026 11:13:58 +0000
X-MC-Unique: rVUJpBFLMomBP7eAxe-npg-1
X-Mimecast-MFC-AGG-ID: rVUJpBFLMomBP7eAxe-npg_1797246837
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4bcda4c853aso2299284f8f.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797246837; x=1797851637; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yMUvN63YvT+GEneWUg7GT4dzQYbX6tvorSdIfQayjQU=;
 b=NC5OsH6zOIQm9gYdhsMLeUUEgIV2S7SVFn3Ll5K+RCZkA5pXiDZ0IPhAsvOdh2QG50
 8tGAmcktWKPGfmfhO0ADkxr8sNjOtau+yZkSG3qzf3vK2tMwiM+OlbOAhb/aKI+zYQ8/
 fXIt0x3uk9ndxYx0w9qBCzCp6ETYHH3qM0XNE5mVOc4AD42fATxNW2ypCgP3k/QwXzN2
 uPIS9tl8QdpgbO+62q2oGd/AQsH8aBxErAd5WU2Rp7u0Bn/bu9G17eyjrDFNrY+/f15p
 L5uj6UoEcxnvSN62kWsEf4/KBrsVPpnr6wvx2g4jI7k91aeNugH15HA2HJYQREm2ZwCR
 32wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246837; x=1797851637;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yMUvN63YvT+GEneWUg7GT4dzQYbX6tvorSdIfQayjQU=;
 b=Vkzi+d9xczIBQt00YrfrA3Sjwh8ku24qyfjrFITNnmOkB9N8Fx8ITCKPTQlnhxA3uv
 FFZUgxlVjcYlUubacsjyQlgYQ1LT/ZZOHrK531Z83NmwjNB0VGdNu7iae78NThzg+OuH
 K9p2dqMKKfVyXMfWaG448cXBqHlQQnI1iZvLoOflZ426dR2Y+sdmyJHPPjMo7g/RU0yV
 1hGAzYVVS4CCYHhNTemyQ0U+j40sHpfxqNqxk4xIl57M6Lsrz6kBwD2xvyue1IV5ljXw
 VKvV9NQYwaUOudHZxTDUgvI5tQ4LlLf+cufsMHlxPkhS7++Gvv10c5xbnOszUxByMu5J
 le4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEPL/AIg4iO7xBJtaJAPyG2uLcvLLk1VxcHDYi3+iF0LF1ocTYqbe0cVhCIjTj7oeQsoYBb429WfIyF@nongnu.org
X-Gm-Message-State: AB4q+uHOnEe5rnTBUWf3eHehJv0Pv7DzLtqFrjy0JWLnqNPmfoxjjhz5
 mDfJJZbYZeFCbcmT6m9F10HUA7eDBdXcMbjlyWVqOleNfSbRdCLOwKcSXxeIRnhNdgPhmLUHSH5
 I7EEkTY6XfXH5S1zyeDSG23fpyIywuVVRgLDSgCWBqVdsTmb/OeEgCdlM
X-Gm-Gg: AZFdTZcW5x3kwoJuqEF0N8GgyHmGN46L5X7RyF8NW2r0MRJgImT8octyG8Ju9RoXn5k
 HwohL1yMX0A+P1tz1vANVGk+HPKJ+ToF8Qgwv4YjPiO69Ths3xMeK4mTe3OFQt+9iLjqXgvQp8k
 RQt1QUhFUO2ZNbQrNrA0ARP8o0RqrsTIDeUYamxrtAP/tQxRPhtPcWhwYtYY8QGaIVuqNWjyy0L
 N1WkmqaDcqltSKVI070nkPPAO/pLFuIlYGs+hVAlGrTMSWR385eWsrrQcVwaaeeXv7yw8PEE3N7
 AE1Q5G9SMDOz3uhPqpnWKzLUoAM7euCspJpBOiKxScAaMtlsp8ZIRLyioyWRZ5YSShFp3vESJ6n
 3nqXm+S1MUfVGpXpyQxHwETmgeQBhj1NHECKRX0Ii2g==
X-Received: by 2002:a05:6000:3101:b0:4a4:c39a:1d4d with SMTP id
 ffacd0b85a97d-4e5592ba335mr8523904f8f.52.1797246836569; 
 Mon, 14 Dec 2026 03:13:56 -0800 (PST)
X-Received: by 2002:a05:6000:3101:b0:4a4:c39a:1d4d with SMTP id
 ffacd0b85a97d-4e5592ba335mr8523805f8f.52.1797246835646; 
 Mon, 14 Dec 2026 03:13:55 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d16cf51sm8920356f8f.45.2026.12.14.03.13.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:13:55 -0800 (PST)
Date: Mon, 14 Dec 2026 06:13:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Alex Fishman <afishman@redhat.com>, qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <20261214061309-mutt-send-email-mst@kernel.org>
References: <20261214105030.94251-1-afishman@redhat.com>
 <20261214055418-mutt-send-email-mst@kernel.org>
 <CAFEAcA_MeOUcB3D5y7CijsZx=sAjE74=XZ5ZMDxAOGJityg8vg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA_MeOUcB3D5y7CijsZx=sAjE74=XZ5ZMDxAOGJityg8vg@mail.gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:06:03AM +0000, Peter Maydell wrote:
> On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:
> > >
> > > +#define UI64_NULL (~0ULL)
> 
> > I thought we have this in the common header. I checked and we don't.
> > Either move this to a common header or just stick to 0.
> > Either fine by me.
> 
> Is the name a standard one for PCI or something? It seems
> very misleading to me, given that it isn't actually the
> integer version of a NULL pointer value (which would be zero).
> 
> -- PMM

CXL uses it for some reason. But I agree, it was a bad idea
there, too.

-- 
MST

