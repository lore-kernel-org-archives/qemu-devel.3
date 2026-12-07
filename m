Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D42D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Exyu/0DY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CvSe4zOZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xag5I-0003TG-Rr; Mon, 07 Dec 2026 16:17:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xag5F-0003RU-U2
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:17:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xag5B-0003C7-S4
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:17:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796678232;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=fc1dmSOPQ7RSu4L2zR/VurNxiOvY6CrDSh6n69/eX4E=;
 b=Exyu/0DY1Ov1Akpm8xcSMi1Eqlvx8bK58WMm5y2qQ+FhkCR0SBssBIOL6Z4tbVfjGlsq6D
 kWrCtNq9WoxVOnUCUpU0xkgzBr+odwDP+wmBG4MqkwHnxOwWLGgPZ1txJ2QDOqjh25TBQX
 y6sSR5yI0EQmsG5znM1twPK0i9f1rvE=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-540-um9S36PDOdWAeF6t0RtQYw-1; Mon, 7 Dec 2026 21:17:09 +0000
X-MC-Unique: um9S36PDOdWAeF6t0RtQYw-1
X-Mimecast-MFC-AGG-ID: um9S36PDOdWAeF6t0RtQYw_1796678228
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so739414885a.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796678228; x=1797283028; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fc1dmSOPQ7RSu4L2zR/VurNxiOvY6CrDSh6n69/eX4E=;
 b=CvSe4zOZRPbwnru7YV4QaeZYLErFtFzqCb84jqnY+isu3PuFkQWG6q36FRS08MenYS
 w64Gbyq+FkoryM+mUgb9y4msNDE6loFC8wbsJnW4YzawROHtAQWCMP99h939kTbet3xF
 kJMLZ6e4nRzzbwvekrEp45bsRJXKIyjTDNtvxn+KAuSSpDelnYc3RbkCoHxK5NKxxger
 KvbcpwIKLgxJtJc/O5l1ru9x6XhwU1FqD8fKU59BFVfTTR6TWIIDV4DdS4NKtdkBsvJ8
 25AbwGruqBKzYyvB7+zwpV5B9qlpZXIuFFm+jcy+Iqf8BlD8ZJ5prRDu9Pc+EHcf1No/
 EJrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796678228; x=1797283028;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fc1dmSOPQ7RSu4L2zR/VurNxiOvY6CrDSh6n69/eX4E=;
 b=BpfrczwuemaDGisEbA2C0lq9ZGgtqMy0uN7JHHx6QOON/9wK9f3PrOIihZqHAMBfKx
 6iqo4puVcZOlobbkPll63SPnm2VbuR5ntqrraJMzrexJYuq9lR5KmBUWFyevCbUJ3RQy
 TQxBvOcy4jCKkUgk/lU0TxjNWPlgFUToTArQiKpipEPbncCwbcrFyb31M27zSajOtZQd
 tFCmAdTMX5TueOprrXa0izDLi6dKad/IbQZi/lz1VwLloXaUFeHzfSxPOXECi2kFFwUd
 9U9jFbvV3iNhokWJeLECD0OaRQ/dTBgmifXY//2Gr3JAFM/6UkO2NSeKITIm9Go7s+k3
 FSjg==
X-Forwarded-Encrypted: i=1;
 AL+hErERQEH6OF9PcX3Ip+WrizIbqt352/ftwq7iFfVgIyeMX5uaCOTl4iIsXUsv1kiXLRB2dEqsBLqnZaGZ@nongnu.org
X-Gm-Message-State: APuU4Z/hCF02RXCr1eRUaIgfTYeE9U3fDGK7Mzqmsw7mI/d8Hrjmg1V1
 fDWj7Aim2xd1Bcw84lto8bGFR1IF+uMTD8I3bbvpMKf8Vkgv8J7cuAeJ+z2kS13M6Lqe7+S+euC
 pXfae0bws0mQlJiSiBZTG+VTNxk2derDtmGfhzeMO7wa+v+6456c3rfHM
X-Gm-Gg: AZFdTZe0GGRykAo/isBQYuGVQ7ZvTYTx4uVa5SRWgT971P/wHQvJocabDiHepWzr0yf
 tFjJS4cLBSSfDsuU1aM0vSkcAiOWTELqBAfNJJ8Hjofa2rkuM/ftKaQF3WQh5apeG5stkuv9oqX
 MOSMTRMP231hhXJfzh7eVLLsL3mkgqpAZfLZYSHw3eA1BJ5NWTkCTmmowq52fss75XZQpt05kyV
 TI2zl1AmmO4CAGAOnW6daidoO3hfH15h8OxoCHK+nsDPuCm9BMTsMo31ip2e2IUaMQHK29cMCop
 2D6T9sETwIlOZfx5z1wOuOrxT0WcfTWL/wvOGM552CX6sSAQd0heyWni3CbSEICKuy9HScCMQ3t
 Qf0HJx+esvKxAf4I6NOat6hSzYUGc1ZhRdII7l7Y7Ymk=
X-Received: by 2002:a05:620a:4612:b0:93f:3565:813 with SMTP id
 af79cd13be357-94a8268f745mr1854561085a.9.1796678228407; 
 Mon, 07 Dec 2026 13:17:08 -0800 (PST)
X-Received: by 2002:a05:620a:4612:b0:93f:3565:813 with SMTP id
 af79cd13be357-94a8268f745mr1854553885a.9.1796678227766; 
 Mon, 07 Dec 2026 13:17:07 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f5180a5sm1018357285a.38.2026.12.07.13.17.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 13:17:07 -0800 (PST)
Date: Mon, 7 Dec 2026 16:17:05 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 01/13] runstate: Rename VM change state handlers
 "priority" to "depth"
Message-ID: <axciURw8O0nksRT1@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <1eac2289128bda1df0e8fde970c11c7231b1d052.1792758435.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1eac2289128bda1df0e8fde970c11c7231b1d052.1792758435.git.maciej.szmigiero@oracle.com>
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

On Fri, Oct 23, 2026 at 09:16:12PM +0200, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> This frees the term "priority" for implementing an explicit multi-level
> priority system of these handlers instead of the current two-level implicit
> prepare_cb() vs cb() system.
> 
> Signed-off-by: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

