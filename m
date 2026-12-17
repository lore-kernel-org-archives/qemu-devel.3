Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CBB606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hGB3EE4D;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lLI8bkBG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKJ5-0005AI-2G; Thu, 17 Dec 2026 17:50:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeJnF-00079t-2t
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 17:17:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeJnD-0000F3-Lv
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 17:17:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797545862;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E28EsoZX+vebh+Tf0rdIuQZgk+L9uIR23zvZPxNK8L4=;
 b=hGB3EE4DCsBZxr0LPcueiDvanDckSyrcLjo57SJDh9wvwBYHhEF8j2tiWiSI9qo9/SwaoU
 sP6SndBCZR+s6K3DEI2FdDOABESxNmjJeA6hzU8wupS3Gw0bdxot25bqh4k1fcXoarksoP
 yaKUGGsUhPObL80/vAjWgocn7KxfTmI=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-304-BmpeaflCNxWS2MCjJXGlMQ-1; Thu, 17 Dec 2026 22:17:40 +0000
X-MC-Unique: BmpeaflCNxWS2MCjJXGlMQ-1
X-Mimecast-MFC-AGG-ID: BmpeaflCNxWS2MCjJXGlMQ_1797545860
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5602d358163so16577101cf.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 14:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797545859; x=1798150659; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E28EsoZX+vebh+Tf0rdIuQZgk+L9uIR23zvZPxNK8L4=;
 b=lLI8bkBGe8t6lc0/AybNjvHdS+uaqKfVVKSYfhqzk/Sx1iv973ZZr/cHhw9CsERlMK
 s44tYo+PZkMO5j1ZTzTr7ZxcpSxW9+KI47bkxIzir3Zy604pfKLWAAPygaN1uDZ30VDE
 fUTcycteWen6xxMFOWpmpHcaba5ex565y3lJRQey/jqkMhcAcZOrm5eRsKhi0IAkrcRw
 +DwBBo6am3362Dx5NbJs/F7GQ+XpYWTRyQOthPPKp/pgIX9M8q5252jU2ASWTixBJNca
 yFfm0IzHRAqDLCL5vmFWhtAYK5javkX4GyfiWp2YszMp9SVaim2oopSUwgRAhyrDgfsK
 3S6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545859; x=1798150659;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E28EsoZX+vebh+Tf0rdIuQZgk+L9uIR23zvZPxNK8L4=;
 b=rFLgKcrsNJlvrXMHCcGVLuk02QinGNUexE/VBi4VRp6KRYTv/02bzF7+Y6ioKQ8Y8R
 3t2LpT3j1jbdz4Covk4M3JxQQLVXIZhl8gFKSVPQWbIkvkZejsZwbQDYw52gPQjPJLFj
 9FSOa9mcngYuzyU3TFXlwCmTWdU5eV2TWv5fwTPRvPcTjT1Ix8mqQPyNYlBKorttaek5
 ocO7uSb2YzpbeZP3HpaFkL+9w6YDHzuQ8wY34M7NsjXEhEnTi5YggQ/7UNX7J1Z1+QkG
 +TBeCMSBGG/s5M2tW+wn/VLYEvea5LnggcCD4h6FEvy/Rd8a8OzKyoI0CIUsJlWZtdYA
 ItBQ==
X-Gm-Message-State: AB4q+uHUSaXURf/fZYTwO+VVxM7Jd8oV6p31FWt2kc/xwYj5nViioh4u
 re6kI0uyDIIn1hMuBXBzKu1yfQtXo7VFxRf51hO1dJQNrZSd5drwztZ8FmCseEFVHsYnITC6nij
 ZLYuxfpGaxfvk/rK+ybQTUqxP+1ygHhh7TIYe4SRjoyH92hgxeTKyB08K
X-Gm-Gg: AZFdTZe8W0stffseeI3DY12/v35ztqDh4hEynp1/Ubevm0qUXB5HueRnuHyQJbkSuo6
 w4jvhpR3Zm+faRxwMUZIbHhamOK01pPB92RUcsQaAAr/PKpS66TLIfJRA3IunJg1PgnXyfY65zW
 pmKd8N7mmFenL1GRfPiI1dcSy+uqchm7MaQeCFmBP6bbdhY09b/h53dj8K4nEB5lXSyff1Ef36u
 Z1tQKpCkVbh7Ucfd0OiSb3AyywtUoFRWiqD5q2hVnynwmXXKwBEorGTNXGPeyFThGtBSD5eIT+k
 +fGHDvQ9gaBZ+yKl4LKkNReQuPPKdqjahokZfJx3tgmlFhP4Zp4n7SsIf2x+xJLtTMcjxd8NG4Q
 QRdGOAGqO9ldP3zkp2R7MecyyVfftLzF8R6F8bac/oRC8iJnbYyJLbi4=
X-Received: by 2002:a05:622a:a8c4:10b0:560:4660:c40b with SMTP id
 d75a77b69052e-56050abb7e3mr46411391cf.31.1797545859375; 
 Thu, 17 Dec 2026 14:17:39 -0800 (PST)
X-Received: by 2002:a05:622a:a8c4:10b0:560:4660:c40b with SMTP id
 d75a77b69052e-56050abb7e3mr46410981cf.31.1797545858861; 
 Thu, 17 Dec 2026 14:17:38 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e0e58c2sm54397791cf.28.2026.12.17.14.17.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:17:38 -0800 (PST)
Date: Thu, 17 Dec 2026 17:17:34 -0500
From: Peter Xu <peterx@redhat.com>
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org, Jiri Denemark <jdenemar@redhat.com>,
 Serge Hallyn <sergeh@kernel.org>, Juraj Marcin <jmarcin@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Daniel P =?utf-8?B?LiBCZXJyYW5nw6k=?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 00/21] migration: Handshake feature
Message-ID: <ayRffu-U084gUwQ0@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <87a4m3vavl.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <87a4m3vavl.fsf@suse.de>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 06:46:22PM -0300, Fabiano Rosas wrote:
> Peter, that's it for this round, I'll wait for your replies before I
> start to nitpick too deeply.

Yep, I'll digest them slightly later.  I assumed many people waited much
longer than myself, so I should prioritize them a bit. And I still rushed
on this one to make sure CoCo guys have some reference in case helpful.

Thanks for looking at this.  I hope this chunk didn't ruin your mood for
the upcoming Christmas. :-)

-- 
Peter Xu

