Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073B3606A334
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yv1zsarF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m9+owg/E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbCpy-0000BJ-MM; Wed, 09 Dec 2026 03:15:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xbCpv-0000B7-Bx
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:15:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xbCpt-0001J9-AX
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:15:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796804135;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=peUA/4TShMMOvGcpWoNtlwtbRw4HChAbFeZ9otKsY/s=;
 b=Yv1zsarFTI7Bx58KrUi1pyx7L+irlkxlF+l4vJNtZjU/3N+BRp2Tjc1S2vYh5mKOUA0ZQD
 5sbp+I/BjzUCECy94O5gWQ5XvvXL/1gR69UStEdvheUHYBpkVZ+b1jiCc+4nnAU57WIgl+
 i353whx/tAjK0/Vuzgftloy0EbJCWAk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-358-m6M4OmEbPnm4rSAIStUtAA-1; Wed, 9 Dec 2026 08:15:23 +0000
X-MC-Unique: m6M4OmEbPnm4rSAIStUtAA-1
X-Mimecast-MFC-AGG-ID: m6M4OmEbPnm4rSAIStUtAA_1796804122
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4b9f361d9b8so464731f8f.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 00:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796804122; x=1797408922; darn=nongnu.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=peUA/4TShMMOvGcpWoNtlwtbRw4HChAbFeZ9otKsY/s=;
 b=m9+owg/EbBNKOtJOSIUzr9302dxwUeAymjzsuXTBgNel3622SN37Pdxwtn2cbgtx6m
 guQViK3S9MEomTNhT8MTogZz2M7dNNOWxkh8tg0KsXgX89284LHU+hwUzBTpYwYzL+J6
 bo2hHRXfptpcrUs+V50dNIavh6JmOYLxUkbin9F/oETTHDDON1pBBuWRVH9ohLNRd6s/
 JqToWrxnMRyS8yn/55+wK0qfiPtfDeF4DSFHn3ApgDxNei101H3Cdn6jvg87Bj6b4V27
 u/j4gExYuLM8oNN/7vcP1V8rOeGFJXj96FXXr+juRy601OoeQocCEh3g/kqUgeffFD38
 B4Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796804122; x=1797408922;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=peUA/4TShMMOvGcpWoNtlwtbRw4HChAbFeZ9otKsY/s=;
 b=qEeMwmXid15VIY31hj8+9Q/tHhAf4LsHAvM/SpvdOCCc5DNXr2DLGcJkJdamhKWQWE
 vLXzegnYN4nQNqEVWWEZHuGadT8fTt5wg58+0D7VdlV9HzpzoNHG3HopmvhqlFV4rlMJ
 2UiK5WkZLMtcjn/lKCzVaTj3eBnvc2K8MFD1hdXL2QdHqYlCk5Wpf6YT8Js/7w+bqn4K
 xl3pKG+HISKAhOCDJv4MVuxVvMj/08+M4Ofs4WXvi2NRY6itUWLPwxFWCOGZx+Z9KNNA
 ZplAkavFUYfHR/AnWvxEpfLd+skifJcIC7YQjt/xz4Sj0/1Bz3Ng/L3/8LhFyoVoamxB
 k0Ng==
X-Forwarded-Encrypted: i=1;
 AL+hErGTiggGTnNKBQMk0kRbbBf/sSK7nS9e4GZr/W4bRGrYiD8wMjG1gO84YOa4eylictHTInKHYBC7HVuZ@nongnu.org
X-Gm-Message-State: AB4q+uFbwOEAPBB2EeUa19BIq8mbMjo4ggZ1NZJZbVht5PgWnJ+Nw1E6
 TahKTOSoXO0L/DUHPwtDSYwAethpZSexxYIvq1U0QvqVfIY80DCQGsU/v1Zz9B+5slCgWqCamsV
 qdpSeMddqh6NK5c5n4gFjNWh8HP/3Tr5FBLtW/cRCWwukKPiGX94zT2Il
X-Gm-Gg: AZFdTZe94N4hAIkz65DSJiYNqGw1jeywdR56M7GyMX9CPNTOWbTNn8CMfcdB/Tnr+V1
 xtq+FcCLDoxVCKSgQT9yidiTNwKOsZmfvb5FTuJB3SbYZ5Pg7eWqV5eaVLjpXjrs7gYqoKwm0Gu
 Ad9xhs9YzKxdEkHeo5vIXu8veTHyFN+S3/xgGlG+c4n+JFzZdvwozvIyTgFp1CQox2vrFUGpiOS
 HXcmqB1KgTwiJS6PTad33XDiS3ef7eiJ2jLr6d4LPaFq44pSyo9vte2Jbw0GgNVhH5OLL/WfzUX
 YpPBLu05A0n9FCbMhPbRV5fULyruoDDLvPG4rkAAM/hY4BTs3k1aBZnjVQl7hieEtyUAfleH+Ft
 Mc8jPjLdVGkC7zhGQfdctxHRfXUrdAnunjLyCNueLwwmMWrZZGFkkxnNZjy2CHwv1UkxNpyQYlD
 siiBP+u/OjxIjUy3p8uZqq/0H4IkOvDrsl0vmSrXh77sXBSpznOlrglrqyK3jj0UGj25E=
X-Received: by 2002:a05:6000:2b93:b0:4ce:4963:cbd8 with SMTP id
 ffacd0b85a97d-4e0439edf88mr2669554f8f.1.1796804122381; 
 Wed, 09 Dec 2026 00:15:22 -0800 (PST)
X-Received: by 2002:a05:6000:2b93:b0:4ce:4963:cbd8 with SMTP id
 ffacd0b85a97d-4e0439edf88mr2669507f8f.1.1796804121981; 
 Wed, 09 Dec 2026 00:15:21 -0800 (PST)
Received: from ?IPv6:2a02:3100:5ca6:4402::a19?
 (dynamic-2a02-3100-5ca6-4402-0000-0000-0000-0a19.310.pool.telefonica.de.
 [2a02:3100:5ca6:4402::a19]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be58casm4845016f8f.17.2026.12.09.00.15.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:15:21 -0800 (PST)
Message-ID: <6e7dcb6638bdf1f593e71bf48add0c0d0f007209.camel@redhat.com>
Subject: Re: [PATCH v5 1/2] qga: Add guest-get-driver-packages command for
 Windows
From: Felix Matouschek <fmatousc@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>, qemu-devel@nongnu.org
Cc: kkostiuk@redhat.com, michael.roth@amd.com, dholler@redhat.com, 
 armbru@redhat.com, fdeutsch@redhat.com, yvugenfi@redhat.com,
 kramdoss@redhat.com
Date: Wed, 09 Dec 2026 09:15:20 +0100
In-Reply-To: <abd2fe4cce5bbb1a4db857ef00255b010960a78a.camel@redhat.com>
References: <20261119072437.1418565-1-eashurov@redhat.com>
 <20261119072437.1418565-2-eashurov@redhat.com>
 <abd2fe4cce5bbb1a4db857ef00255b010960a78a.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=170.10.133.124; envelope-from=fmatousc@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-08 at 14:15 +0100, Felix Matouschek wrote:
> > +# @name: published INF name
> > +#
> > +# @original-name: base name of the original INF file
> > +#
> > +# @version: four-part version from the package INF DriverVer entry
> > +#
> > +# @vendor: package provider from the INF metadata

One more, sorry for the split:

Add optional date (ns since epoch, similar to GuestDeviceInfo.driver-date)
and class (INF Class=3D)? Both come with DismDriverPackage for free and
would allow more flexible filtering of the returned data.

