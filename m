Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F2B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g2qZhFXo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EBbyB72y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKc-0005F1-SH; Thu, 17 Dec 2026 17:52:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeJ2Y-0007f9-8J
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:29:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeJ2W-0000Zz-4i
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:29:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797542965;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gpo2aKd1bW5hp3n3KBC1q4P/j872hGChOwZB39EjIbQ=;
 b=g2qZhFXoElvuBAAkBOKoXmZDOJ9PkcMUJ4sEUULxcEsoKZjEkkr2jXDjbfP7ECrGV14rQ6
 rbY3+Py7eYGZXi/AeMklUcZbx3eijzH8QTkn7DubBoX3DdgqOhbwGQujAqTWy0SSrOpD/M
 07Oh5wy90k2OREY/GNtaKFP2Nqnsmzc=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-vXL2IsZjO6-kqvCZTlsUuA-1; Thu, 17 Dec 2026 21:29:22 +0000
X-MC-Unique: vXL2IsZjO6-kqvCZTlsUuA-1
X-Mimecast-MFC-AGG-ID: vXL2IsZjO6-kqvCZTlsUuA_1797542962
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-944138ed63fso193085785a.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797542962; x=1798147762; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gpo2aKd1bW5hp3n3KBC1q4P/j872hGChOwZB39EjIbQ=;
 b=EBbyB72yDKkNDEi20vvlvWmNzPOEOaxDgJxCLkjLKJa1okgdL6QNg2OpYxTddayhiA
 kYeKROSeCk2ydv7AsseF9N1uWuTYDoOYjj0b18kSYHbX/A1I2Z5Fid8uUyvIG0R56pXX
 NMh+Zdb1QlJUwfPuszpN2jjDvf9o+v7Z+spAxaTF9pTa9wdXcw586RM8Ifu/LE55ypI8
 w9E5PLQJx/jrHji4FX0osZUdyjpR9PV0b6DgAmZ0c0w3NaN/yorop+eSrifyKbELoOfI
 veiAm2h1prhKWKP6GuNqgNQSZE5FrCAC6RWoiKNesjN6/YsTYZmpNvEwIvKgftJMe7AL
 +dTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542962; x=1798147762;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gpo2aKd1bW5hp3n3KBC1q4P/j872hGChOwZB39EjIbQ=;
 b=znYPJ57ImfyR6rUCVPLVoY+WZQjRN1/mtsDUj4MNItUkrfwsypoAyfW+rbe6JMFleS
 0FRPsR9g+bduYLG7ZlVKKDe2po+4n+dW28nYl6mpxAW7Bq0esLF6CujV5bqGdgb8GWrw
 9JQBS8xYcsTFIJbmqIcMrx0qKdgKtVZMCCvkwQ/808xAxIYnSWRBryd9tOqsXGRjmHfv
 enzoOveIZp5Z/Erhg+AzWvTqKFp9y1B7WcfmbeKZPnpGVYPF8WLcD54Q0jiy3lWA46PC
 L1BnLB47Bs60qTu4HqyXlAG6UVYLirfJGSncs7qtbQL5MmSONXK2V7a/Rri/s7BCe4JJ
 ivWw==
X-Gm-Message-State: AB4q+uHe/FO56yJ7kmGAvwahI60yclgI10ARgfZi4Ss7xZxjUmHKgHjy
 AgTcvNjjHbwScS+DDSkV/nNHQUejzr1O+oVbfIBSboAvIvheGP10CnH8TiLSm3sgIsq8cWNMmJ4
 wZ+wbFKZAdlTm5gIU4a6iTZMACW041l+pUdyLUQ7ABnC3ZABAkXA/xYkT
X-Gm-Gg: AZFdTZcIxytwTGw6CflM5x0yTV6EpB2gaTxZxACik9LhiLw+/WFQCRoDqtWIsWpatSz
 26slCAkiWK20w5zW0pcJJVmmo0QMgBBbFk1xauiVS6XcByyWZacGBJqyoLUYTxQmX2pyrjxbLsZ
 5s6Hc6TGtMjtbAAoeAXABm3g84i7YJfBwnT0ThhRSBzPECqVeq6ORnG0xzt8MQJLpSkHYolGNdF
 Wt6HZaSBuyBP4638UJZkzlwgwsmKOMoG4JxtIihsGgmUIXABSsWZS+s87pensCiB8Cg2qbVncYi
 MxFh13/vJI/4/oOcY6aarb0LDa7mTNnhgL6WR+opUMiDdt1HN5yoHyK8v6TYql1GxJ3AFwd2FMw
 xQVe0m1MeIN6JvjHPKJJ7EOZf+rhBFGVum7mA5WYF2qUr5Xauu+GMS8Y=
X-Received: by 2002:a05:620a:44cd:b0:949:6530:816b with SMTP id
 af79cd13be357-94f134605b5mr615519285a.61.1797542961978; 
 Thu, 17 Dec 2026 13:29:21 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:6530:816b with SMTP id
 af79cd13be357-94f134605b5mr615513585a.61.1797542961415; 
 Thu, 17 Dec 2026 13:29:21 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3aa7f91dsm501326785a.2.2026.12.17.13.29.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:29:18 -0800 (PST)
Date: Thu, 17 Dec 2026 16:29:17 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Philippe Mathieu-Daude <philmd@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, "Denis V. Lunev" <den@virtuozzo.com>
Subject: Re: [PATCH v2 2/6] physmem: pass the FlatView to
 address_space_translate_internal
Message-ID: <ayRULYfTKXiaYHtY@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20260911142345.3999518-1-den@openvz.org>
 <20261105172244.2804598-3-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261105172244.2804598-3-den@openvz.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 06:22:40PM +0100, Denis V. Lunev wrote:
> From: Denis V. Lunev <den@openvz.org>
> 
> address_space_translate_internal() takes the dispatch, so every caller
> resolves the view to its tree first and the tree is the only structure a
> lookup can go through. Take the view instead and let the lookup reach the
> tree, so that a view which answers some other way is expressible.
> 
> No functional change: every caller already had the view, or an address
> space to take it from.
> 
> CC: Paolo Bonzini <pbonzini@redhat.com>
> CC: Peter Xu <peterx@redhat.com>
> CC: Philippe Mathieu-Daude <philmd@oss.qualcomm.com>
> CC: Fabiano Rosas <farosas@suse.de>
> Signed-off-by: Denis V. Lunev <den@virtuozzo.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

