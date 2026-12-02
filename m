Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0800606A333
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EIniLfFT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ha+U3W0l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYldX-0002XT-QA; Wed, 02 Dec 2026 09:48:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xYlcs-0002Cj-Fw
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:48:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xYlcq-0005yE-QH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:48:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796222879;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=OIMYMJaCg9Pk3cRZ0x86GDeyD/HD97rcPQ5G2t8H0/Y=;
 b=EIniLfFThkta5kmMdnXIMkumFEDNngEV+h1O9I6YRw4uMee8nLNb5auuTmNUBRSGLjwvNA
 vyoDGf7dzhAcN2M+woukkKKmTn8Hc8kSbIGUjlV/r1SulWpMwiFJiDG9SYmcy9mZQci4lA
 hKynZOyAA+e7a/DeXQTjKHxbcRnp3xc=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-W0-hpq4nNfW3K-C_z_dFqg-1; Wed, 2 Dec 2026 14:47:57 +0000
X-MC-Unique: W0-hpq4nNfW3K-C_z_dFqg-1
X-Mimecast-MFC-AGG-ID: W0-hpq4nNfW3K-C_z_dFqg_1796222877
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92104826f9bso238480516d6.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 06:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796222877; x=1796827677; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OIMYMJaCg9Pk3cRZ0x86GDeyD/HD97rcPQ5G2t8H0/Y=;
 b=Ha+U3W0lvGx3xUB35N6579WJksoDN7pSoGmsyQdCsC3ExbWWRhzhtOzkQ6Tc0XwkEj
 BjDZIX6KA0OclIEkbKMuVgopnMqhspVr0DH6VF58lPtsGfZ3GIIf6AtJZFeK2wSPr9Ok
 V2+yC0QE4bQIcXmBK3SgwL5BPAcpcGi99M07eJ/BNyYgX8UutavY3B9sRFtE1cfp758E
 a/ajGljIq21mSgACbnaej4L+QGpgYQNl8Q2pUWR7h0rO5N3qPJwyU7dZXu3EyplIX8AQ
 MDilqD4S6LCT8zssTsKf8LA4cUbaTNH9fKTMuV3Da10Rw3+ZpN4w75jGFUzCVgzT1oDo
 /c8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796222877; x=1796827677;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OIMYMJaCg9Pk3cRZ0x86GDeyD/HD97rcPQ5G2t8H0/Y=;
 b=O23HQH1QDaUAb0LV3QGLT1Vi0vtNJ4J09j0MT3XuMBgD3U1In180nKM8homsw0upzx
 jdHsMm9T77ZUfmPdSqXkyuATKKOiEmW2SQXd6Kuc6bwoTHr4tKRL0x8m9CWMrl0ljJpk
 ag31/oBOoFLYwPq5gXXkfXG1d/DwHRAMTuPKG2Q2kchuAH4N3/kQ9evtOEOpsVocqYI/
 kQeY+l5zC6A+W4DBhA92dCG6fg2RjKXRTJEe/b4dpNncvNe+eQhugUAqzJLp6HufP+n/
 t0IQzYzUGC2sIKCqJoVDdpgLGBDcATu+R2sNkfoYY/npfUTnwIVj5e4Exn7JQoqPYsB8
 rnJw==
X-Forwarded-Encrypted: i=1;
 AL+hErFd5nvRbO321e5Y6YlcFupXg0dfzOTVQ6GXLQ9oB0LwcFIs7hAGbXnwFhcm/UjALNSX/7w0Nv7o297e@nongnu.org
X-Gm-Message-State: APuU4Z/Wv1NdgSXeQ4VorXW46YV8IfdWtfio2/LhkJ8YzMfcK3wr5CmM
 +1C11U2Bce28kgR+Is9/ILnS3bHEjgB4APw6CHE4HK1VzfVECa3TivRZkKoP8WD0vAq8fK3swpx
 UuhWJw1WUfjEwBeJ4lyIheHf4Fji6Szd3BfEfQvMW70HRrIMcCtJwkhQ0
X-Gm-Gg: AZFdTZeP4mNURSLU+UOebF49A27quLb5Y07UY4mrfQ+48lbKb2VrfKWoPNIq+LDShFa
 B0OolKI0cqlybFAPFLK7j/f0LCwoXKzYTOV49DnwpUE1secgoFCSCYvYhCqxGNHnNPI8gaktoKn
 pz2IefliYCVnIcvMiA32yPq0cRjTH7CGiWWJ7KPCFOk6Qsa17eOdOl8ADuwzavtXSVlXXKBvf+B
 HSRcqbzx+fN1iVGQkOwpB3Sk4ORu5gkr6Dvbl4dBJ/TS11jo+WRMAVL7f6q9yj4CWQVatlciZnx
 b8u6S/eOFyYx/xH7Pt1Bsi4wZsiOm+ip4pgU31fxGgMHBIOByMOye873ADVKv/MDKOa//jir5Sh
 FTmiufeXA1Fcvs39J4V2ge+boJqT1tzvOLjpQyIL82Bwu
X-Received: by 2002:a05:6214:62d1:20b0:921:2cb9:4506 with SMTP id
 6a1803df08f44-92134b73592mr565093316d6.45.1796222876767; 
 Wed, 02 Dec 2026 06:47:56 -0800 (PST)
X-Received: by 2002:a05:6214:62d1:20b0:921:2cb9:4506 with SMTP id
 6a1803df08f44-92134b73592mr565092916d6.45.1796222876157; 
 Wed, 02 Dec 2026 06:47:56 -0800 (PST)
Received: from localhost ([2605:8d80:6cc4:a979:c5c4:9953:5c59:2e99])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921349f6959sm351285506d6.31.2026.12.02.06.47.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 06:47:55 -0800 (PST)
Date: Wed, 2 Dec 2026 09:47:53 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 00/13] VFIO device migration parallel state transitions
Message-ID: <axAvmUKEcWawkYMa@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <9c550da4-adc2-4435-ae1d-b73271859fc7@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9c550da4-adc2-4435-ae1d-b73271859fc7@maciej.szmigiero.name>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:39:33PM +0100, Maciej S. Szmigiero wrote:
> Gentle ping here.

Sorry for being late, Maciej.  Will read the series before next week.

-- 
Peter Xu

