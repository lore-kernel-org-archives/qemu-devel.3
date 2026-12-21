Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52A5606A686
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E2KdN0TJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbko-0003RI-JU; Mon, 21 Dec 2026 06:40:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbke-0003CU-Pj
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkc-00012v-Um
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853222;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uk/t2URshp2Qh1q/1pbiidWxnkOpglcWOWQFwHvZnGw=;
 b=E2KdN0TJsPPsciZeoAN8qpLR+2pIJiegFZiHrjp7VJE/Peea+2+HjW27cF8bN3SJXhpSIf
 CnMp1mFL3PYsaC1bfiII2riTMgpBww32bMstwcEIfQJySUwAAPs6POpBjE8uPCrdF6jtSZ
 TYYwXd+6/c/deGqNLDcKNop+4uFDjVE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-440-Nkvo78u5OmqxtzIKgurcFQ-1; Mon,
 21 Dec 2026 11:40:20 +0000
X-MC-Unique: Nkvo78u5OmqxtzIKgurcFQ-1
X-Mimecast-MFC-AGG-ID: Nkvo78u5OmqxtzIKgurcFQ_1797853219
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4985218004F5
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:19 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 983A5421; Mon, 21 Dec 2026 11:40:18 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 21/27] hw: mark buses as secure if used from secure
 machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-22-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-22-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315053.2414377.15841303892488568825.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=391;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=uK3tyzlsJV5E75p5z2adhPTe8J9GlSjf0zvfW1iMdmU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iToG9D1BRIb2orOcgF9by54hMDo6fcwt3S
 rqoKAq7cAeJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5cD1D/9vTPahMAyH6QzgGON9mr/JGOHMzOMxILGOXenbmYy0NfK4qEKCjdKpqtC8shFJO2MR3/g
 YXKemnGl6Il07z38VHOOIDQ0ff5s3GxDmgMeHeW4v6TrIcno1Qm4keSzItmVjo19T+KSLlPvU+K
 y1y/dQG3vRVNso85op2rqlifD/JXIn1ZSvrmEVBASwMPeD3XC+Vb4qMNUyr3i7GljpI/RT4tHka
 zGcNltIpl/H1M6PsPAczY4DH1EJ31zQAEOMrzlRdW/PbR4rWlN8F2EMmgmjmTuCSSK9XivY9qpO
 liniiz7ENO7hdfgUtzg9GaVwaHYHzl8CfxrxkS7iN6ObSm25Ov23/YTMWMjlUwhaZeQLO9yQg8g
 watZy6UQynhh55hWqpxLLGFIh8CDAGeI6QVdcgRW0WylbaGhzqX2ReziYB6VTX4IiythVL2+cE7
 4xcbOOoCMcDjPHZdNhH4lxNNL3mpBWyTK4a6VkRm/LoSS4emyShL4THTGkIFOhOeUaFw+qSBEqE
 WXy3OLEPfHSVOovpGkUIgZP/kE8XURxMEgB0Mug92t1iWvHTxsLFo2L8CSYnUjFANfk8tY/EDtc
 kdbUyFxvclZ2/cI6hb7wsBOELtHb90kd1qLaX662OaerZyddjxDWKce+2K91wUmxDBu5LjWv1dW
 YuAfKVBnSLIpd/w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:16:58 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> A number of buses are used by default as built-ins from machine
> types that are marked as secure. By extension these buses must
> be considered secure, so mark them explicitly.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


