Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE645606A33D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dwd/wTxi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Nm2aXdrp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdU1p-0003FC-2i; Tue, 15 Dec 2026 10:01:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdU1m-0003EM-0t
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:01:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdU1j-0008Hs-7y
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:01:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797346874;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6x87CFn26rQLtfIqVelGVNei2wutZenCHY+4c92KrjQ=;
 b=Dwd/wTxii9mOqiqlxjmL5VWQc2Cby3jwXHVGc89XWDzckmm1Y7dKaG1b/lNrulMveCO+dZ
 1cYPWONXZY086FLQLDSzHCubil0RYnCf9cLQzfFIPHQQaCuoJdzRzxhxVEQGqSuVdJ14bR
 POliUbC4r0YPVQt05T2pzmfeCpCJkW8=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-n31yu3UuNb-vSgWqDYvfcg-1; Tue, 15 Dec 2026 15:01:09 +0000
X-MC-Unique: n31yu3UuNb-vSgWqDYvfcg-1
X-Mimecast-MFC-AGG-ID: n31yu3UuNb-vSgWqDYvfcg_1797346866
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so906555eec.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797346866; x=1797951666; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6x87CFn26rQLtfIqVelGVNei2wutZenCHY+4c92KrjQ=;
 b=Nm2aXdrpsmMOJNg5SGkiuGeCDyY4/dTqhOEuCAXjQKtwDXCqVvsusBEtGPFJvXfXCr
 VdtBq6l/TQLeYB50/+y8ZQfXcGXGGAfHfeqSVxtDRkA+gKw2QNzo3CHz/ic3eEJaa8mn
 15u1WOrCNba7ZU8D38YgM5w0yxTY5hcar8Voi0+grNphQ24e/zVMv+z/7Ezg1mWbV5Jt
 0FLNJepztQKfMFr/DF7jqNdzfTsOBjhf0NDhF11TOKJqE9Be2A5S78+brKXbGKjHHCYn
 /oZXCPomDVVBy6YEbbdRAkAhpYr2xPwNcuO5gYIZ09qQeNCfnHK3F/oLJcQEZjudi6fJ
 14xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346866; x=1797951666;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6x87CFn26rQLtfIqVelGVNei2wutZenCHY+4c92KrjQ=;
 b=0LMgzcpMlgT0a/WWiCw0nfe9mqP+sq29jNxXdI9Qb3pSMnRLBdcpm+WbgdgezQfEr4
 sDfZey0884hry8zcGThGMxOvOXLnjADYfLnrP6A+yku83TpHPRdO59I0kO8yJ6+TmurS
 ElBfR2+Mp1+sjJsQ/pG6nCRtLcPuos3XKo220NW1y27DYgZPoWBpCOdxZ3hHI6Gtavuq
 MVHm6IHR9We9dDdz7qW+7sZ+3YkOvW2ZkIMKJHOx0WYFkSnaIczH+24OE76w4D/W6fik
 KR6LSrriJ0SJaJXn34aoZmMQ9fBTnOYQS5d5D/H/0dl6TYwdCqwJxroZHa1WXrm9BSjD
 zdjw==
X-Forwarded-Encrypted: i=1;
 AL+hErFgcaW53cAqhJZ+zVeKz74KpOqiLwhfQcOF9tGkYSVUH+76wVJ9rwGsj/QWZBsZqFbHvEJ6RWLJ9LlJ@nongnu.org
X-Gm-Message-State: AB4q+uFhP16Xmp4VJiaKFKAhZZikEd25uaiy7tsQmVUOsohmNkYUN7sC
 iP2bgDvEtvm3UdBMsmwFPDZ1SXQSx6aEaoraTq9VGB5sC786jmW0umn89AFUckfuDEStxK3KfhP
 uXTEsoWf5x5MfpyF0NKbx5XJmkITC0GZ/g2G4HeQxjW/i38GYoTQXWN5T
X-Gm-Gg: AZFdTZe4Yos1vgvl9GkkdotbfiX33Gr4NeS29eDSd/UpgJLXndCpcT7E69Ml8MTunmm
 0N3pK2cGAHCAvN8Eh7dmOLPSwYF2MJBQ6UiAqrJTfDLWf9H3Au7S01ESFBpg6CEBjmxyR8joKAO
 2Y7KPIALPqtputfTIAn0tppBTHzsfJDR4Dz+RnXCmONr9QLTki8UKSCCt6EalRJMLLm+Wztg1hs
 D/M3WTx1S0gbms/LqAklaDrmYf3F1fBNWkm+MJkwuuL7WlY6O+O2ga831ZIQS33jc6/QLBNhl2o
 /yhumpebVf+QsNWCHMk2PYjEdf64c9HMOcTUPusNem7strGEPzOy2CL84/arV9lU7M5UHMre5zv
 atLdqmS+EPAaVGWqZjaK7j0Fnhp55CMK2m28+b9o29Qw3hkbDQlNtPPT9
X-Received: by 2002:a05:7300:da12:b0:389:f4b7:eb47 with SMTP id
 5a478bee46e88-38a3eca21admr2349491eec.16.1797346865716; 
 Tue, 15 Dec 2026 07:01:05 -0800 (PST)
X-Received: by 2002:a05:7300:da12:b0:389:f4b7:eb47 with SMTP id
 5a478bee46e88-38a3eca21admr2349452eec.16.1797346865083; 
 Tue, 15 Dec 2026 07:01:05 -0800 (PST)
Received: from localhost ([2605:8d80:6a22:5fe0:29f5:f68d:248f:c211])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419ffe03sm5569672eec.13.2026.12.15.07.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:01:04 -0800 (PST)
Date: Tue, 15 Dec 2026 10:01:02 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Avihai Horon <avihaih@nvidia.com>, Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org,
 Narayana Murty N <nnmlinux@linux.ibm.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
Message-ID: <ayFWLittVsRrMQhy@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <590391b6-a17a-4786-8180-d6f21c28950c@nvidia.com>
 <960a1570-54ac-4a83-a751-35b18f520794@maciej.szmigiero.name>
 <ayE4TG5YLDsm96Mo@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <2828fb7a-23b5-434c-bb00-10daa4e8935e@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2828fb7a-23b5-434c-bb00-10daa4e8935e@maciej.szmigiero.name>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:47:41PM +0100, Maciej S. Szmigiero wrote:
> The new code is doing the actual state change by calling the old
> vfio_vmstate_change_prepare() and vfio_vmstate_change() VM state change handlers
> anyway so if prepare_cb() was kept implementing the old way in VFIO is just
> matter of registering these two VM state change handlers via
> qdev_add_vm_change_state_handler() as the old code did.
> So it shouldn't be a maintenance burden.

I think it's better if possible to replace prepare_cb() with the new API,
so prepare_cb() is not needed anymore.

IMO maintaining both prepare_cb() and the current priority (or depth) is an
existing burden on its own; it's not obvious how they correlates in the
current code base.

Thanks,

-- 
Peter Xu

