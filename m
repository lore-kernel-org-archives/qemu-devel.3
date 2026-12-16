Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29D3606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RC5n5V1V;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PGwdZIdZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdojJ-0002eh-PB; Wed, 16 Dec 2026 08:07:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdojH-0002eM-C9
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:07:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdojF-0008JO-Vi
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:07:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797426452;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xYCUX9skWfdwMUmEAQ7enhSacv36bXsQ9oZV4TAGHTU=;
 b=RC5n5V1VJwQwfS+SfRfuhB7AoYAZFwr23DW/d3JhuYmuPgISBsLg8BYvAXIG0iiCVTcZCv
 JAnVzCsu3QPb6xMvso2TpyUvR7GOSAlsGPqZtAF3EBlFmHMkGirDVoMxqYdA6PAg+lSd4D
 b8GduiXgN8jsFHZKSnWqajc8yC+0JIk=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-689-bu-4FcRbNJWzliHi6d6NCw-1; Wed, 16 Dec 2026 13:07:31 +0000
X-MC-Unique: bu-4FcRbNJWzliHi6d6NCw-1
X-Mimecast-MFC-AGG-ID: bu-4FcRbNJWzliHi6d6NCw_1797426450
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d5f78210so38585546d6.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797426450; x=1798031250; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xYCUX9skWfdwMUmEAQ7enhSacv36bXsQ9oZV4TAGHTU=;
 b=PGwdZIdZ/5NkqwMqZQ8Ci5UKzVPETAqAv1M7e10xgoWeczOQ4oBkKczRG1X3ft3f5y
 7wIuRTUMWwWvE5Anh79jq9LMek4o+4R1n6d4Glme/6HkN3tmWZY9b6ZZOkb8FIQgGFDq
 zgvRPOLOdoXFjZWJZr/Q/0cC9CzmIqYrmgq1HJiuIYYo64F/WskUScQsjXk/7OZpxeVf
 wKQBF4Wua9jLAHXLtSPDBW6d9/T2uE8Ykx4wcf3bs4sYNkmgB6RnMxR6j4bTbfG6EZK3
 x8yD+t5hQ7xXtE6qRZbpOR1sokYftPf27KS1IS309WfdZEyC9JOIR1strCTDxDQEILiP
 GeUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426450; x=1798031250;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xYCUX9skWfdwMUmEAQ7enhSacv36bXsQ9oZV4TAGHTU=;
 b=uX4mAlIPHEUu6AytECQN1xGD3BWI16jDu9d8dalmpuB8nqpo9BLvKNb/XhjXJMFJBh
 a5WlqNSbsA1fOG8e0obr+0+vqD351jz5NmnkBbod7bqycc8BdveCAONV9HxD6BZYFMmy
 4EH7kQD449RpXc2Zxh7q+4loEApcpouJhiGUED/iJqwvgK02t/Po2fXs5TGkkFG6nEbU
 qEehjEzlJ/G2O+tO0nzmbkCZQTcxS5QqYoFN1NS64zABbEXoQIJywE9sInwuX2JCSKyK
 mPnxoqrqC8MkBaeCZYIH3EpUTp3t2EvEpcsoPPlUM8bAeV35nGyEy7H5fLEw3k0TDZ8x
 hIEg==
X-Forwarded-Encrypted: i=1;
 AL+hErHMi5hgxYZCYhW2We+Oj0aezdfkGLA72s4lR6m+OyRjkaHtp/SizSVwaI4rAiKeGk9zKF/0NPKNL63J@nongnu.org
X-Gm-Message-State: AB4q+uHRdWLNN0DOwcAJhl3XQcON0vvMSo53u8k78eXowUNlxW1cHcqu
 Gk0qbcF/X8lngFdkW733RKsPzkPYDuvkUBOozp+KkCi7PaP9F3YaajPcNU2aog4T1/BF8RGqMH+
 YY3Dg2zIJxrOpiZPcDDdwsKP/l2r09Go0pA/sYY3vWYRhJS8cRHRO72Cj
X-Gm-Gg: AZFdTZdRD2P1bJGOANJ9zWSF10qXiM/qhrj7OvAYkExgA1xm9pj5eBQUKJ8myKlx1JZ
 HG9ShTKOLovOT0O3zHEvqgMvlCRwcJ/t8jHjweYqJoaICj8TQJCz9xK8Z1C5XSmBSpB2oUM2mNP
 8APmJmvNHwno0iEpmrjgaTJi+vSJtPl0BHDkG4wa/S8gAcT633BXOAiUEGFxaS5j8a1f3APsLg9
 z0nrgHen0bUKSN4eywJhXwa733W0V/cjba9eFbACgokSvBKBJ8sbTBJT0/dPUsSVANrObFhp0YF
 H4El+w8udzw2sKp1hiqyVZDxlO9GUPDPDeOG+HC+b6brWikKReKn/Z3VXGuIaGcK+AOgNLnla/v
 qW3Bw7JzQNjdOOQnni1LS/7ZBI89h3UV1nIniPM+ZleW9+n6rFaaVzrs=
X-Received: by 2002:a05:6214:f64:b0:921:3171:b604 with SMTP id
 6a1803df08f44-92436805ef4mr39957406d6.54.1797426450264; 
 Wed, 16 Dec 2026 05:07:30 -0800 (PST)
X-Received: by 2002:a05:6214:f64:b0:921:3171:b604 with SMTP id
 6a1803df08f44-92436805ef4mr39956826d6.54.1797426449628; 
 Wed, 16 Dec 2026 05:07:29 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357d30c0sm18377106d6.12.2026.12.16.05.07.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:07:29 -0800 (PST)
Date: Wed, 16 Dec 2026 08:07:28 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@virtuozzo.com>
Cc: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Eric Blake <eblake@redhat.com>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org
Subject: Re: [PATCH v2 0/5] migration/postcopy: report destination states
 only after the run state change
Message-ID: <ayKNEFgXN7dMa6cl@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261110183257.2930908-1-den@openvz.org>
 <3fc39347-0ae7-411c-b8c6-7dd5497498c8@virtuozzo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <3fc39347-0ae7-411c-b8c6-7dd5497498c8@virtuozzo.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:56:18PM +0100, Denis V. Lunev wrote:
> ping

I saw there's an email from Eric that you didn't yet reply on the last
patch.  Do you want to?  I commented on most of the rest.

Thanks,

-- 
Peter Xu

