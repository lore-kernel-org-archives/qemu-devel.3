Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C35606A31C
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTD/MLyI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QPdIJA/K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xag5t-0003gf-Vw; Mon, 07 Dec 2026 16:17:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xag5s-0003fd-HO
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:17:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xag5r-0003Ub-4s
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:17:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796678274;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=EQAmIhHV94684fMz3byyqTnnoF98x5l4lgNWWL6qOd0=;
 b=RTD/MLyIuZhalVk5PLOazQXACBOM6A/QM3R8B3E50MX6jv+DhLTa4hoIqQjTkX/pLGN0nr
 3YZdp3kep/TyPXxhc9L0qgQiKw2ZxqGc+ziPyJ0plrOkh4mjDb56qlLQ1uIt7Vd/eaAcmN
 36uP85Lma5h9uoSfTR73WfgpxP5rtxg=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-m32VSajIPk2uHyik5ZwMwQ-1; Mon, 7 Dec 2026 21:17:52 +0000
X-MC-Unique: m32VSajIPk2uHyik5ZwMwQ-1
X-Mimecast-MFC-AGG-ID: m32VSajIPk2uHyik5ZwMwQ_1796678272
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a934be4c7so243530685a.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796678272; x=1797283072; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EQAmIhHV94684fMz3byyqTnnoF98x5l4lgNWWL6qOd0=;
 b=QPdIJA/KX8kVtzOcmIx3gV2kGLSkIQT9FFCrRkoVTayYuphdEIG5up9w2Ejrtq5lRv
 bXRgEYMZ23NesAFLov65hfW+BAKXc/LeSkL0udc0LDNVwiNW3t2uQokI2WZDwAB/xVh0
 oIGXUMB3Z+oKSQATnaEeecvVoRO4z7B1t9Jxcxt0fKi37FyyJf1zpgGEXG9a7494NOf+
 cpo1tXjsfEwiyn9GD3PXcnzXQP/C+xYxFfD2S8VRsiCM96ECUwdHfSvh9nNh7eyNOIqb
 YC5vUeKJUq5U51vIx/3Y81yPjXhkqmOwxqGdt05qFSgYgLiY9Jf/KbE32vxrll4Opd4z
 MhAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796678272; x=1797283072;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EQAmIhHV94684fMz3byyqTnnoF98x5l4lgNWWL6qOd0=;
 b=o8GuhfO2Xqw+39eVhUPt14My0P9bJjfL9Nvgq2/X3cz7LfTk2ZMjAINbZR0BzRxANC
 xIRpSjgWiViq7y1Pyp/3tDV6bmQq2oa6+CrryqL5Y5nvLt3Hjk3pIIYBxbMWJmjcBarN
 Cf9wjPMkBxSxxx3OtBeuIYxTRJOr6LbkuXtV4wFBwlwUwufe4yHwXZL+8WFmviBX/Tzy
 rT/Eln/HgEcxjBar/gwDrQq/KlJrqctEUZ5CEmYvYRlr1IJV15P8Prclo3JStU2soky1
 hj9LWbzuJ17eSBzPTnZgZtOX5UtgUsW9V8Hi1IcpHm9NV2gMCQWM70NSmj4Zqh8SVvVz
 d3yg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTY/6vHM1y6ywpGpTBIYnFFbsLUJeeag4yn3LwIXQxdUUNWp/yVqvrfDpwSnogNeDHJuHdkFRqqM3O@nongnu.org
X-Gm-Message-State: APuU4Z8QpB2QX0eItyUfBpiWW/OgzG6Uf/4AgdHfhgnIjnz1jwYL4Gw2
 Zpm68drjNlEg4Lz/qTr5x/uAw9uHLSOiyA48j0pEhX4qWHbZ7uZXQSUExKhDcbnJFOQpxs4lOsj
 ixGNLJSC5K3RgXtZs1K+hnxZf41KBhotevBbbBmdgjRKb2DhQZDlK4oFN
X-Gm-Gg: AZFdTZdZNYYqhRI0ZSEnzpyvnAg+0hptGVS9Yteh7XEDYTl3OSNY5ezXPkqUlEhh+g5
 pKqpy+kSWBfcdDm/C8kyDQxuXgbxJTOr2Z9cmsoqX6OO9TPUE+y46mAu8L1ROyjLLcbU9MJBDlG
 06FYDJVN1Hs9sjCINdVWCuGHJU8kL3xcGfp8JoMoBIXlxXm9Q0GnuVU9vVmWeChttKLbL689Gf6
 tPQ3+CZ5LgXB0dWE4yCUGKGyyUD8JndYMZCq90KD2V5c5+Rq7j/GjothYcJYpb4ZbBfAGFTVtgO
 6N8Xof8PEte/2B6IGAvjsT/a0cfaN1re0klHPg3ROIoQDYJGUMYPtItBoMwhMXP4os26Kz5JLcd
 nsaNUxtF9QW4tmG2U18q9aAJL5L5FfiluQ+YPBblpFqo=
X-Received: by 2002:a05:620a:3956:b0:949:3365:7402 with SMTP id
 af79cd13be357-94a82792306mr1553119485a.17.1796678271679; 
 Mon, 07 Dec 2026 13:17:51 -0800 (PST)
X-Received: by 2002:a05:620a:3956:b0:949:3365:7402 with SMTP id
 af79cd13be357-94a82792306mr1553116385a.17.1796678271150; 
 Mon, 07 Dec 2026 13:17:51 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f38b794sm1017958185a.6.2026.12.07.13.17.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 13:17:50 -0800 (PST)
Date: Mon, 7 Dec 2026 16:17:49 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 02/13] runstate: Introduce VM change state handlers
 explicit priority levels
Message-ID: <axciffXZnXonAGbK@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <a0b20e201722bbcebaf0d29d7aa6cdb68e8a0ca5.1792758435.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <a0b20e201722bbcebaf0d29d7aa6cdb68e8a0ca5.1792758435.git.maciej.szmigiero@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 09:16:13PM +0200, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> Replace the current two-level implicit priority system of prepare_cb()
> and cb() with explicit multi-level priority system.
> 
> The old prepare_cb() maps to VM_CHANGE_STATE_PRI_HIGH in this new system,
> while the old cb() maps to VM_CHANGE_STATE_PRI_NORMAL.
> 
> Signed-off-by: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

