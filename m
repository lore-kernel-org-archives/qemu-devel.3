Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88168606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GMnibBKY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SlboILxz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5nL-0002mx-0A; Mon, 30 Nov 2026 13:08:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xY5nJ-0002jt-4S
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:08:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xY5nG-0001y5-FR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:08:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796062082;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ttrlfi8aXWvhjGycHlGCM4cxHeJQHC7tNH3EO0A4FEo=;
 b=GMnibBKYhdF4KAM6MiSRIqK9rIhmVrwCWxeE2rd/OE/D8BEbthrsriar4hVbQCN0teEvW9
 ejA4W+lvwM7Q5ukhe8ojQcHFtPI593uaFZn/15QDC5oYmXnDsX1rtpj1rud0WGso2ll8QB
 k9cFbwX8VUDsd8iZZY9Os9dMDQRjMoU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-319-LmMDjF7BPUG6OjvdiZg-lg-1; Mon, 30 Nov 2026 18:07:58 +0000
X-MC-Unique: LmMDjF7BPUG6OjvdiZg-lg-1
X-Mimecast-MFC-AGG-ID: LmMDjF7BPUG6OjvdiZg-lg_1796062077
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a589b28bddso2266323f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796062077; x=1796666877; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ttrlfi8aXWvhjGycHlGCM4cxHeJQHC7tNH3EO0A4FEo=;
 b=SlboILxzSbVokcMoIzJAiR3SZhyhPhBMag7wZudHLb72/FvfmyGb9BWGoTA2/4vXtr
 BNNKbnaSysl4EcedcSTolKxno+A0My5ZARw+FX7JqXoMxBBVMg53+BEby3e4qOE0aeEZ
 ENv513FlpqcJ6EbckODf21nl2GPbgCyCs+Y4SIAvsanoQJBDsr7c79b1ECcUFWCWDrZc
 aCYFAYGCQplga9lYWUK24l+U6eNjvqTBvVz0OE61RhKoAHRxjpWr1ZwKHRXQa6d4LHim
 x6WUJ7WcUmyiajK3uSUa4EFVeyQzS5f+nkcAhKzsOSWdVuFtso80v0K9r9If5KLPKEpw
 1AVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796062077; x=1796666877;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ttrlfi8aXWvhjGycHlGCM4cxHeJQHC7tNH3EO0A4FEo=;
 b=2vFy8GW6nJCMN2WhllQwRdkh0J3RO4iecHeEXK9D16/0AuGGLcOGGiG6EuPWoYdhT0
 ffzJ1Gn5wJl7+G3gf4eB39JpRkwb4PpAEsazVBKC+rm7DzD1CV5AXRBasBnB8Fwwx4fl
 oaBK+TaZomB7nQFkU8JCb8i1oLdYVUwz25lwLe8hoRKG4dG+YF18Tj/PirN5i1vhF2kt
 Rc65tb+7naJG/o4MJpEgNDOUy6XJ1MztjyvhLo95aIx6D/ABVCtzDDuHjRbQd9VKl3bL
 Iv9ObR/BkSkmndjikEe/8trUfbXOBuQJwj5YHCFLOdjcVCORN9tACEobN5wA+Lqndae2
 /yFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFnqHU+Xv/0ICZm13HrfArICu2ZKv0SBS3xEXJRHqTGNGqBYBgpRBjhWYpkB7GMlWyQlpM5inr4F/eS@nongnu.org
X-Gm-Message-State: APuU4Z/4DmjTExIPpDE3C18LfJF0fWNT5ZlNU1s6tjXUIh0rPv3ZkSW3
 bKj3FAl05Gpzvb+kGFSd5Mfko2XsPTEiVJwlqgdES3Wyxj9UHDiXx8tKegTAHwyG2iAD8rtahUi
 iqUBZcS9NTWkYrtY6qu7DEaet/mRjzrczBprcIgMQ6npOvzd7AOMqEsOi
X-Gm-Gg: AZFdTZfAbbqT8xUohaOlKEHiCYLoWporCwGlDU3XUHKl/3xo3PvYG3mwFfooya587pb
 ZVmr//Qwv6AezsCtP1n384CvWls4mRGfJfiCR9mC4F4yFH2MUOShebsEVeNSAuGvbKMSmtLP1+W
 +i6zR5ZCHmKsvtiGGB+SB1hpFTGLf4D/mawdaCCjMfbwsdByk+jJQVJ9WjXetuWJf49Dgf+vvsp
 XzLBGZ7uYgxl04fjXz7OKJTi4jvNKOGXwRWlEzC+h/tj2yM2xuvlViYQI6TJHnwzA7RehW92w6i
 cDh/OGES8k9+I7O6+KPybTi0CVpdxQMDK1fatqLJKfLwfPmET06ZhcFc0IhXYrkNmdvtpgh7/2j
 82E+lR9Q5WWcvg7x8a5759jKxV9duWYPur8I2Yr7qRNU=
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id
 5b1f17b1804b1-4bb888130cfmr781023075e9.18.1796062077263; 
 Mon, 30 Nov 2026 10:07:57 -0800 (PST)
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id
 5b1f17b1804b1-4bb888130cfmr781021795e9.18.1796062076447; 
 Mon, 30 Nov 2026 10:07:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1294585055e9.11.2026.11.30.10.07.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:07:55 -0800 (PST)
Date: Mon, 30 Nov 2026 13:07:53 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Tommaso Califano <tcalifano@redhat.com>, qemu-devel@nongnu.org,
 qemu-stable@nongnu.org, Laurent Vivier <lvivier@redhat.com>,
 Amit Shah <amit@kernel.org>,
 qemu-devel-bounces+tcalifano=redhat.com@nongnu.org
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
Message-ID: <20261130130725-mutt-send-email-mst@kernel.org>
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
 <DN8KZQZL4RB1.21IXQFUG3RC98@redhat.com>
 <CAAjaMXab+8HEAsVA2TuNrUs72EaPykQJxCW7TC3j750Ohh-j3w@mail.gmail.com>
 <CAFEAcA-04FT6n=zTxz4fK63aOZeXWjHhw-C8+DVkKhZcNXpZXA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFEAcA-04FT6n=zTxz4fK63aOZeXWjHhw-C8+DVkKhZcNXpZXA@mail.gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:45:19PM +0000, Peter Maydell wrote:
> On Mon, 30 Nov 2026 at 13:41, Manos Pitsidianakis
> <manos.pitsidianakis@linaro.org> wrote:
> >
> > On Mon, Nov 30, 2026 at 3:31 PM Tommaso Califano <tcalifano@redhat.com> wrote:
> 
> > > > VIRTIO spec says:
> > > >
> > > >    VIRTIO_CONSOLE_PORT_NAME (7)
> > > >
> > > >       Sent by the device to give a tag to the port. This control command is immediately followed by the UTF-8 name of the port for identification within the guest (without a NUL terminator).
> > >
> > > Please wrap the paragraph, lines should not be longer than 76
> > > characters.
> >
> > checkpatch did not complain, so I see no reason to send a v2 just for
> > this. Thanks though!
> 
> Checkpatch doesn't complain about lots of things that are standard
> QEMU style requirements. Commit messages definitely should be wrapped
> (except for special cases like "this is a URL" or "this is verbatim
> output" where wrapping would mangle things).
> 
> It's the kind of thing that can be fixed up by the applier, of course.
> 
> thanks
> -- PMM

Not me, I have too much stuff to do as it is.

-- 
MST

