Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADCB606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUO0Q9K7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k6llhTya
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdojZ-0002jF-Tx; Wed, 16 Dec 2026 08:07:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xdojV-0002ic-K6
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:07:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xdojU-0008Jw-8e
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:07:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797426466;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ONUYmVriFnUcvLLHIEz+Re2SWu2B/a7+yUz0wBkyG4c=;
 b=TUO0Q9K7UQnu2kLc9dMZ/T8ILGYBNjM1H8CI8EQfcuhZ89UrLDvEiWyMSBviEQt8ELBRWQ
 o2BSI+BVjYlDSvn4vGMYIERW8Aq61TRylmOO7EedjHihMQUS2ihw4rlKnUc5xjWBNDxBtT
 rpATUfY86leBitfGJwZzRmIRZVZf4Is=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-538-SFsr0AJhPma9LCp-QIDLyQ-1; Wed, 16 Dec 2026 13:07:44 +0000
X-MC-Unique: SFsr0AJhPma9LCp-QIDLyQ-1
X-Mimecast-MFC-AGG-ID: SFsr0AJhPma9LCp-QIDLyQ_1797426463
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4eb00d2ee40so356002f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797426463; x=1798031263; darn=nongnu.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ONUYmVriFnUcvLLHIEz+Re2SWu2B/a7+yUz0wBkyG4c=;
 b=k6llhTyao3ETRB0lmXFTFimO3D0QPEbpzH1GCRhQlNz7TAvF/cuDb2vJCgc/moiKFk
 sD8vpQR46gUHfVNiHRUB5+Fo6eWKmSDtQLKeEupBE6uoEkllSgIPPkg9XSBvu0N9S1yX
 QqCDSj+XLiNSowl/IQzFMxXJSbHhKgpu0fXzacBvVz1nCy1d2+EJ3ThAST2dj6dtcfpS
 K1hcwCx0r1qoBOYwAxOLtQz+wf8yfiPVlRBIVocnnnv94h3dWuzp5C6euHpeVheW8a9f
 N8tgR14V+p3itcG6ZOUj6hycKA4gsrw7n4Y4L27vOgHoPGGSCE0sOfyTVSWZj1Kq/E+o
 SLUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426463; x=1798031263;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ONUYmVriFnUcvLLHIEz+Re2SWu2B/a7+yUz0wBkyG4c=;
 b=mkTyYLU7agqBTjiuFjY42apHS98oSUAAjtd/Oq6cxJZR5Ce+FHWZPT/3edYErO/XfR
 17msxRQuiV9kr9w1UVdTN0APy7hE+NoA+LjNUjUvOPmI1ylGLYyaAL3pZfopt+8f8kct
 eaqVxlpLu2dzCuxYIi+RSWKOb/9bDwv89Ds3n0kGjcOekiwgYzEH+m6CG2ghZeeRNTkx
 TjSB3gEok/aBd52UhVtNlJcXsiX7PxwWQ56YmquzcGB0h6mNkiSxOLwRCloKfjQ0Ribp
 46E0jPKqvixr986AorXNWbqjrB3efgtI+/RWez3sL5kzj6+LM6yzihTvKy5L9KofaK9Q
 u3cw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJMTsekTZYLi6M18yIdHcFhmUOu1eQOnGXIlvOxg0d3ogsmeTGZ4vZtl1YJFDCYdYUwYF7jsr609jJ@nongnu.org
X-Gm-Message-State: AB4q+uHu5dqvVCGYEbDJ7W3Lhscx5rfR+I/QlyU4wqJV79mfzfBM+Web
 TzcNdw5NAaKz/aoRV+uOdewQ8c/gvEq0/4fnGckTomerQy2ax9EsOv3Q5UAMi5QY9UWan069vZy
 n8nTVqqY1lffclK2Q9GV7d5RRRdh1UGfAqGB2MNEuLHS5KUNYRYxRF4q+
X-Gm-Gg: AZFdTZeKKRbuD+J2Az0IbTdecLhgOyyaFgBwgCxXfNtSFB4MHOIBkDReBJxmHuPU3xn
 HveA6m8cQ1ovLNw9ZZPO/d2a8dVh6Vel/fa2h3naMhbfFwpLFwRkcq+HU0ACR4daJDPrmjSHVeA
 PuIotfYmv90Z/WOL8mOWWiurtj0g5HoCalg4EuUJ6XdRkkBl3G+prsjF42KhQUDhrNpeKBLDTDh
 1H1hZ7bnF6PYbnGX0N297JbX82nbbBYVmKF5t1YsaB7XM874qLY67ahNpNnlLl3bgHhPDpvy6jE
 qI+ugFoBT3mv0K7VPtFgkTrCvp3ftGJ8I2DwNUqX5+t9ojuXWrlhFX1KP4Ige4FJmEJsjrY8C30
 8FA1QIX5Dba04ZV6mX9pr6dunyep0ze49oL4vRPSzH5/07s4nhMsKeHOZm4r+7goB7yNAlNuFxH
 MdTSUCNi7JyjL4fdgSGhs8sjHqKiY4FWcHpQ3QJPUGHpEczYAqSo2Sy+3C6sWo7yEmRY3w5qHR8
 q05MQ==
X-Received: by 2002:adf:e010:0:10b0:4a6:b87:d799 with SMTP id
 ffacd0b85a97d-4ea7f47ee13mr3256994f8f.17.1797426463122; 
 Wed, 16 Dec 2026 05:07:43 -0800 (PST)
X-Received: by 2002:adf:e010:0:10b0:4a6:b87:d799 with SMTP id
 ffacd0b85a97d-4ea7f47ee13mr3256952f8f.17.1797426462722; 
 Wed, 16 Dec 2026 05:07:42 -0800 (PST)
Received: from ?IPv6:2a02:3100:5ffd:6702::a19?
 (dynamic-2a02-3100-5ffd-6702-0000-0000-0000-0a19.310.pool.telefonica.de.
 [2a02:3100:5ffd:6702::a19]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327725sm5558883f8f.33.2026.12.16.05.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:07:41 -0800 (PST)
Message-ID: <cd4e09ab4277cb52d65f46e8e5bd78a9502934ad.camel@redhat.com>
Subject: Re: [PATCH v7 0/2] Add Windows driver information commands
From: Felix Matouschek <fmatousc@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>, qemu-devel@nongnu.org
Cc: kkostiuk@redhat.com, michael.roth@amd.com, dholler@redhat.com, 
 armbru@redhat.com, fdeutsch@redhat.com, yvugenfi@redhat.com,
 kramdoss@redhat.com
Date: Wed, 16 Dec 2026 14:07:41 +0100
In-Reply-To: <20261215084331.3382101-1-eashurov@redhat.com>
References: <20261215084331.3382101-1-eashurov@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=170.10.133.124; envelope-from=fmatousc@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-15 at 10:43 +0200, Elizabeth Ashurov wrote:
> - guest-get-driver-packages: List out-of-box driver packages from
> =C2=A0 the Windows Driver Store using DISM.
> - guest-get-driver-services: List registered driver services from
> =C2=A0 the Service Control Manager, including status and optional
> =C2=A0 driver binary metadata.

Series
Reviewed-by: Felix Matouschek <fmatouschek@redhat.com>

