Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60544606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OXt77dOn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NGu1O3XG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd82b-0008QF-Ee; Mon, 14 Dec 2026 10:32:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xd82Z-0008Pg-92
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:32:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xd82X-0008Sp-CQ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:32:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797262353;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HzJrx44fNLcorEdWR8lMIpuexyGqyWnojTsPuYp4a4c=;
 b=OXt77dOna1H+EbjrHGjdUJbrybspWTDtPJeAjFNomPaxlWw8sXcj0MuC/r0xIJlH4UkTKJ
 6Y0LFx/A6izh+frkdoYMBiCDGDFmc2iPJxNeprzSxrWMt9TEW4fvsqtIDcjmSt0cJgZQu2
 sLejjYpge9adbBwT9a/13XZ6R6Tevck=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-435-QmPRg5BvPB-7t4WCpKd2jA-1; Mon, 14 Dec 2026 15:32:31 +0000
X-MC-Unique: QmPRg5BvPB-7t4WCpKd2jA-1
X-Mimecast-MFC-AGG-ID: QmPRg5BvPB-7t4WCpKd2jA_1797262351
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-6803063630dso5196357d50.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:32:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262351; cv=none;
 d=google.com; s=arc-20260327;
 b=fO0RZmqWJQS7TvMUKeeoJva7Qo4tr+eUfU7eLMuiVRzeZkbudozj6BPWxSBLoIX6S/
 fyufFfwnsnNMoW2oBiQRohUNFq5ZcZchmPYRDXHAfP6cTQafqMdOf5QbBSsK84GYQfHf
 gjc6T25zCk1R9ABvzYjFoWle5I/doD+LhGc4QsWa3rAeG1XHYO29iSZDVdWWVkjTBY9I
 UkTx3K+HhVwZMnPt8+wSIXralFhnWaYP3JllLhg0F15yYNkjMR9vK0bbheat6o5ll+AI
 5IkMbO5CU6tsZ7R9skPOPgLKR+UehADc0ss7HThsz5LZG4QPryQDFhVxfeH43n6Rg1/5
 WY7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HzJrx44fNLcorEdWR8lMIpuexyGqyWnojTsPuYp4a4c=;
 fh=4rraZB8PDuABXbd7TAU1TPteeEpxLEY9iZCGVlCWTpY=;
 b=MN2pzuJA3H7gZPNKsrdYNrL06ydpdaGFzOzHrys4nrMHP54XJvFUtCcH4gyl/6TA3r
 wvW3AXx1EcRtJcqGrdgdvEhY5au+xDRmTphIiDDnCyDWeLdcUJUtYeRApi4bEjdJ3iu+
 JfTqBVDuoeC1j/iqzwBoxgHEBo77sBrwJvxSA4nnF81x2/92d9NZ9rb3yfMobOajJ2KF
 yvLgI0Gc96abl4WjfzGv82R7Td9jeBaFlGDFAtgiOBfT18j9zY4P9Bhpo3QyIE9hwR17
 opX98pKck14GCyIpjl6AmwqRUduc4IUl6dtUvdHOc7C73lxSmVaYewuPuE0JIkDJXBpe
 kkXg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797262351; x=1797867151; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HzJrx44fNLcorEdWR8lMIpuexyGqyWnojTsPuYp4a4c=;
 b=NGu1O3XGAj6IutP8Y4GJ/R4BOk9kWZuNd5PnJO52O30Z0Ngugqn223mPnA0rlYGRaT
 UoxHq3cUt+VBb15zeMS7pOuEnNhBfZZ3FwLrSGYIxaUaejBffOXwBsDfFRHN6Vj2NIQI
 ivcLmsaspHvQBhXhi/ots3Z38REgKYXQFuyu9MdAceSfGkKIrpgbxs2ngVDutSAnaxjT
 Q7ph31E+yiYgDXiFyQ9HmbYs3ijixx8krlcCzMXMQPsnUZ6rr+Z1sUQAArewMUGJRVEW
 l0E90DHuDWF7pjdW3l9u6ngrL7t15Yr4hezgiwlI5Ee9BuubIItLpjtVxYx1FdwDj8Rt
 tI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797262351; x=1797867151;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HzJrx44fNLcorEdWR8lMIpuexyGqyWnojTsPuYp4a4c=;
 b=UdyovBzdg8H5lB+VerHa2DT4GrW/kRTQSp9uh9qDeXf5pmDav1Jsk38qqr5BPbYWn3
 VlL8iIqFTu87LaA81pGPiZlgn8JU84fsnhWkF2KKWP3DyvkqMBEFQ2pVn3SuuUWU6CRq
 xTK+t+CaNhpP4Rticrp+nLmn8Lh7bAtOlZcJAaQqfwbFTcbzG8BkoVC9FrzRSTU9OdJh
 4qizDVBFufcxRkGh/ZI81v7N+KfcJcAAgBkRr8ZuM/LlFDVl7+CCX0GdSxmb5uXevnES
 aKm4+nEM9spyeImFJFqFZKUfOEg2Kt2U15EhYBv2QeLqENtKuswXMck8XoA3jxsSY5Dw
 nWIQ==
X-Gm-Message-State: AB4q+uHjasSItuw1+TkhJqbO3htksqL+/nCECUnlvSRgHx3aqQnKvlwb
 7rpOyLbjt1GxZuKHJIDB14tW7gBFZFDWFme064qJfW5q7gwHSLPZZG7xROI7hAVUA+eehNWawoC
 gOqBQs7xwV1oakSKSxVw7qEOevkLhbHAx4MkDU6ogOt8d1/9+lMWe0BsJZrsUDQT18v2p/rnUeA
 3hfN8VLTWeiOk8DQrQLlLAoLRfWJbIRgmAonk6embqyA==
X-Gm-Gg: AZFdTZcPkIYGc/9N32Z3l2TV0GwrpFnXT9XTt2FwXyV7AKrT70GQ8ly3cZPAAWRCsXo
 V8cLyJiUY0m5dxwjmFa9gugU5m3bpwMfLizDxIMWP3OPrGo1lMdamzwbmXir+1z/WGVVXGc6nAU
 yOk9Q8kwraqr4z+FYvYLKT8+czHSnQIRhaCceFUy7827QzxMvArpHEkp1frvrjyCHP
X-Received: by 2002:a05:690e:4853:b0:680:df5:3b17 with SMTP id
 956f58d0204a3-68067e42c08mr1993137d50.72.1797262350688; 
 Mon, 14 Dec 2026 07:32:30 -0800 (PST)
X-Received: by 2002:a05:690e:4853:b0:680:df5:3b17 with SMTP id
 956f58d0204a3-68067e42c08mr1993128d50.72.1797262350225; Mon, 14 Dec 2026
 07:32:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212110449.490000-1-stirabos@redhat.com>
In-Reply-To: <20261212110449.490000-1-stirabos@redhat.com>
From: Simone Tiraboschi <stirabos@redhat.com>
Date: Mon, 14 Dec 2026 16:32:04 +0100
X-Gm-Features: Aa3M54roAGSgqRw1jMntG1TckRJX_aKdmulw04gBNEPZ4-HqbF0VOGvoYQ62Ay8
Message-ID: <CAN8-ONo6j-P7V7Qi28kP1GAam64pKW_8yLjbLqopDwrt7zPtdA@mail.gmail.com>
Subject: Re: [PATCH 0/2] migration/dirtyrate: avoid populating guest RAM
 during page sampling
To: qemu-devel@nongnu.org
Cc: peterx@redhat.com, farosas@suse.de, infra.ai.cloud@bitdeer.com, 
 pbonzini@redhat.com, berrange@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=stirabos@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On Sat, Dec 12, 2026 at 12:05=E2=80=AFPM Simone Tiraboschi <stirabos@redhat=
.com> wrote:
> Two things I would like feedback on:
>
> - With this change, pages that are not resident at the end of the
>   measurement are counted clean.  That covers never-populated pages, but
>   also pages discarded by ballooning or free page reporting, and pages
>   the host has swapped out; mincore(2) cannot distinguish them.

Thinking about this again, on its own this is probably the strongest argume=
nt
for this change. On a host under memory pressure, having the page sampling
algorithm read random pages is arguably hostile in itself.
Every sampled page that has previously been swapped out is read back in,
and those faults are paid during every measurement,
each one potentially evicting something else in a vicious circle.

On a 4 GiB region pushed entirely to swap with MADV_PAGEOUT, one sampling
pass at the default 512 samples/GiB:

  master:  2048 samples -> 2043 major faults, 2043 pswpin
  patched: 2048 samples ->    0 major faults,    0 pswpin

>   Counting
>   them clean looks right to me for a metric that estimates migration
>   cost, but it does change what the metric reports on a host under memory
>   pressure or with ballooning active.

