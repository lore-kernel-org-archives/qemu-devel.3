Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B20D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XOone+q2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p+Mf78Fy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagi1-0002WK-R1; Mon, 07 Dec 2026 16:57:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xagi0-0002WA-5e
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:57:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaghy-0004aY-EJ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:57:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796680637;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HmTtg5XjmcgSQ7+WrIk4Tcz0KrAIBkJlSTYsT5lgcJA=;
 b=XOone+q2gy+x14LkjKEf7dfZtPMwPVmks8wb/yhJ8EZM3ezDkOr1AVcvfDaiM+Omen0EJi
 Ao61uMnHZn2zuyNoux6JsLUt9QG2Q1EBDTvJUFelAdob9U+cdyNEB5fu6IDa1oTzswfbU3
 GeTimZLGtF6gEFttq3gY2SJqpojCtaw=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-186-I5maM_YXO7u2NDqiNbm8Fg-1; Mon, 7 Dec 2026 21:57:15 +0000
X-MC-Unique: I5maM_YXO7u2NDqiNbm8Fg-1
X-Mimecast-MFC-AGG-ID: I5maM_YXO7u2NDqiNbm8Fg_1796680635
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55c5cbc838aso89295191cf.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796680635; x=1797285435; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HmTtg5XjmcgSQ7+WrIk4Tcz0KrAIBkJlSTYsT5lgcJA=;
 b=p+Mf78FymFAwvMZVwZJKwfixTgnnxI+j23wDEv+urg6Pcixup4E7n72xdTVkn38xR5
 9IhSqFTVn+iSmxv+/OO9iIIA9YdC2eupnycz65Ir+r5gAFwN84it0qHLxZCHb7Ay6iWX
 5C2B0PM2O2ciQXZz8c0uSsppMZ2qrx0B/TnVR2pkxtFwZD26HZGKA/cscvbjcWc/cYsO
 EAddNwrn0YdjnO7eOp5InmFtN3gN+1YmLUaMj4WNnYLa59ppW1Ps500jVTG6MuHpyaca
 P5dyB0k5w1Mk23/zcEUdftL9/kPhPOGiLwxNMR/4oh+/uCAd+KCMYYXwWQjQmibFvnyq
 TNuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796680635; x=1797285435;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HmTtg5XjmcgSQ7+WrIk4Tcz0KrAIBkJlSTYsT5lgcJA=;
 b=hWXTzFm8seY0Ys+7E4dwxSE9BtiJs4XS9AgYPLFMGEDH7URihSERewmCo87aGaf0Tu
 FAdfW0cTrhVWJ6g06/DZKDBqpv4eNkOfao5snyC80+Q6PCjokzrU3rT61tBlFJNQFCYv
 b2bgfuEZKc8TMWqUq4mirUBerLDApsHaShF8EWypkq4PjVJZUyOpoPA3sAG4xP7+szZ9
 wBc/qdj/Jq42ClJNT+pEgobWZv8bKNqJ/a7rL8NRP310tpKwvyCXYim2IsLhbf22U0n7
 OmVT0LJnjrgXNrmJspof7Cf+iSfbKrk9GGdlJ2z7yyx2y8TD9w2YDnXRQbZxza8fDaFr
 JwWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFd3RYXvj4gmp8aI6rfWKewsOBhx2zL/IfbHClcBmbTfgopLKLzDr8b5ra6YNkFspKMTzBYv60J9ume@nongnu.org
X-Gm-Message-State: APuU4Z+6s5SfBbK2GfUL2JKUu44sBaQ/06EAMdOqf63c0xTQUjl3lWgr
 6eIFWtIcnu6GlKOGlUmR+F/Hy7XTaotx2mOWce8c9g64VCxzQ44KxnH7zN/1vQmwK11J+9+2DSI
 4qsPlY9tNMlN/oTCR20Jlqf2yNL8jS/gz0SZ6OqRuX+VydyQISoJJSE0e
X-Gm-Gg: AZFdTZcmkPcqrCaKYpvnw3CircDx/h5Mdg2fyMNNwqNrVCLsGL+mhXk4uYNUoXkwrsd
 Sjq3GPU4L9XN5fHxsXmZXUiq7n2Mq2uhAGsLO6wiJN9hLlsqErl+eyvca0oZzvBqNr0FEAuVGoG
 wPi9pCvl+7UZBxRAN56jKEWS1ZN1os1bPiS7QbsGV1trDcIAuFl8xQ+0oLq0Co1TIps/bewa0Bh
 i+q8YwoBmYFTXVl/3C76bVZwLPr9Yh/9tanX2zVmBSZqjQWHyfMOkMOf6LR8xVNnnl0TWrinQNt
 yUo4bABEeq3oV1yFQKErDQY7lCobumEzriccco4y48AmKq/xXkn8xUYR0x90PMy75i7CpdbtXDr
 +4SR3dkxjOQ5MyQn1ObXhjgAXkZW8aMcIHqZhyOeCLdk=
X-Received: by 2002:ac8:6110:0:b0:55e:30df:da8a with SMTP id
 d75a77b69052e-55e385b0f0amr178396351cf.7.1796680634802; 
 Mon, 07 Dec 2026 13:57:14 -0800 (PST)
X-Received: by 2002:ac8:6110:0:b0:55e:30df:da8a with SMTP id
 d75a77b69052e-55e385b0f0amr178396211cf.7.1796680634394; 
 Mon, 07 Dec 2026 13:57:14 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e3664d9f2sm102295561cf.15.2026.12.07.13.57.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 13:57:14 -0800 (PST)
Date: Mon, 7 Dec 2026 16:57:13 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 06/13] spapr/xive: Split VM state change handler into
 start and stop parts
Message-ID: <axcruZ0c_laRoalV@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <8945320039882c06fa33682db6fc0b097e11d7e5.1792758436.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <8945320039882c06fa33682db6fc0b097e11d7e5.1792758436.git.maciej.szmigiero@oracle.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 09:16:17PM +0200, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> This will allow moving the VM start part of this handler into
> VM_CHANGE_STATE_PRI_HIGH.
> 
> Signed-off-by: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

