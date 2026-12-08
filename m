Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D045606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pta9F+WT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y0qo4e6c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2E3-00055i-GT; Tue, 08 Dec 2026 15:55:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb2Du-00052v-W2
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:55:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb2Dq-0007ed-Ix
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:55:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796763336;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ubcfDn4ETDsyxacmPGFV613nQYPjekNYk+C3yzwTTWE=;
 b=Pta9F+WTU0kHy4xv0HcL7M2YaaipFPJ3tEJlK8UWxxhgcUch2wGuLNM6a1miCMpNeWriwZ
 kVoMEXkdOnX4GFhvuFF8G9AkPbGwhZcHrOJ9iUCEJoDP9WFRjOH44jvc9aSVw+EwjegGbJ
 WZEurk0olOBPksGB6Tt81ynzMUix6j8=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-448-RM3_uDPOMHu4IBwuwrpOdg-1; Tue, 8 Dec 2026 20:55:34 +0000
X-MC-Unique: RM3_uDPOMHu4IBwuwrpOdg-1
X-Mimecast-MFC-AGG-ID: RM3_uDPOMHu4IBwuwrpOdg_1796763332
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9308eafb465so69274985a.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 12:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796763332; x=1797368132; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ubcfDn4ETDsyxacmPGFV613nQYPjekNYk+C3yzwTTWE=;
 b=Y0qo4e6c8RSwJZbdNgca2D6lBrSByA9o2CTYX1cjNWVaTcwYORgPNQv7DIyuyDk3Nl
 vuz2CjxRNHt9PutV0kW/8ItHsyHh02hfjsEQl7AAKyk/P2W87w6+xkGuKqlu+On/Mkme
 5yT0u7Dw10XSHlmQjuOpKf8yxzU2f56sW8Gn57IUMs7/SJbkYzkV3n8FOw6BngqUBKm4
 PVkpAbDdnTys/zTVWVM2KzwtwesTWYMQz+B3+6xwgG/PjOQHOSBMQyQB73ITMSDRwpa+
 c6ddHEMyql96aPpjvJGhcyZyrkElamWPmAlUSUE6bR9gOwmyTwJjgGB9oyb14vAYQHVT
 bMRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763332; x=1797368132;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ubcfDn4ETDsyxacmPGFV613nQYPjekNYk+C3yzwTTWE=;
 b=Z9MLaoMoEM30Nta4+F6A+H1eNMMPVfpevNVdsvJm5tyRvVTZ6DGTslos2mY0fbKd2f
 Amp99kShz5fY/Zyp0N20U5v4LMSAU49R0MONX+VPO+k3cbnDx/baQxayEiyMxyZ7eB3Z
 24tKN322jAd//sA1RZIvo3uRril6SEG5ke7rWScYi5Lu6oFgXaZkTX9eLDoz6T3cjHNU
 HUNVNoLTid622Rqlqz+CNfnN/UTe3/ZPhfO7RewJ8EHDNLWcmi8EBdWTjJWj8grz8u6K
 bxHake3J65m39E6ON/oHvSMRFJcEnWje0DohU++TLv6Zwfe5hPdzvaN/S0NTb14ncWU1
 d/Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErEXMjJSaEV/nCYzjRvghhAAQw0o/bcYWnaPmsaHM2aAVlkbEhLsow1dWrTffVIS+I0d4H4T0GBKrLfw@nongnu.org
X-Gm-Message-State: APuU4Z/ldCdi72gi8brKwIdhr5vBJsrrvyoiFnm26r4048NKClSV9zY9
 8Pot0vtTDhQVAiE0MU3dz8+5K9I5KRZb2H0ZTCdgidk4zuw0EVl9kJXudT8/KPZPQryeX/aO3Fw
 SEuYqaQVZTSYktR+T07dd6WPd8xBacvg7slb1VyPT7UdrlIfgM3Th96MG
X-Gm-Gg: AZFdTZfBCMGl0XWCTUfqlBoL/y1Z2pe5qtg8UTlYYm1nl3UBw4BgKkNDeWb6RiLyY5u
 rsgj1kDDtSBvyrlYbgdwnYEzR49zjO1zAEbOC9OlZWR/j8HRajnvQnsSqB3a1swtwM+ZjNs68Lx
 gsbrGbp0HeDri8SFlJLu68fSRi2MpOXSYNakLd9DjHsZVc4BO16h2ObkRo5V3gW/NgvyVNcbodh
 mxaD3AN/qLEjfjVkfub2IzmkXlZtxo52VftVMlIhfYvEmTYHyUBjLGRgjS5B1ig22io6HHWt3g7
 bWBWgIxgo0DJP8Cmrbyas6nU/3VxpCt6QRe9IZBM/d3SKByHGZuKbPCCp7AbD9gCmuxsJYTyIWz
 1ZGdfF+v9KkdT0rdghyzFKEHeVcSr4sTU3Ef5Gnf+ONc=
X-Received: by 2002:a05:620a:28c6:b0:949:4835:c7d9 with SMTP id
 af79cd13be357-94ac2e6aa0amr123724185a.56.1796763332152; 
 Tue, 08 Dec 2026 12:55:32 -0800 (PST)
X-Received: by 2002:a05:620a:28c6:b0:949:4835:c7d9 with SMTP id
 af79cd13be357-94ac2e6aa0amr123721085a.56.1796763331515; 
 Tue, 08 Dec 2026 12:55:31 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ac4486282sm14443785a.43.2026.12.08.12.55.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:55:31 -0800 (PST)
Date: Tue, 8 Dec 2026 15:55:29 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 05/13] vfio/migration: Parallelize device state
 transitions
Message-ID: <axhuwR8ndxeNZGFT@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <192e01ee9a2d89825c8455e48cdfa7ee893173cb.1792758435.git.maciej.szmigiero@oracle.com>
 <axcqtO_3AR4LrBYf@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <41104280-00ac-490d-a1a1-a40718c37951@maciej.szmigiero.name>
 <axhZwZ_sxFawlBUf@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <af7c99c1-18d3-465e-b5bc-88a6ecfac302@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <af7c99c1-18d3-465e-b5bc-88a6ecfac302@maciej.szmigiero.name>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:42:00PM +0100, Maciej S. Szmigiero wrote:
> TBH, if I were to choose, I would actually choose the static object, or
> the (b) option.

(b) works for me.

But please wait for me to comment on the next one soon; I didn't yet do
because I'm trying to figure out something that works, not yet but seems
close..  I'll reply there with that context.

-- 
Peter Xu

