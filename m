Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8332E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AX2dGlHD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcrQ-0008VZ-8s; Wed, 02 Dec 2026 00:26:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xYcrM-0008V9-LD
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:26:29 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xYcrK-0005Pu-DR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:26:27 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b5a6f2f27fso4858206b3a.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796189184; x=1796793984; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dwn/fqS14pkXVL41kd392CXB87/XC8vMQLdQTh0PoX4=;
 b=AX2dGlHD6SjJ5DO+onQkC09psp4pJXt6uVICyYdse2NHkKTNmRCiVvyI/e8ZxNIoLd
 AZaD278cIs+tmKdM8sYlHtW6aT9VyxFk+1WvOj+p2hm9Cug7Zs0k/5bd3DgnEAIbLzFq
 J/2BneighMAfbH90yCVhXk76nclBv5ZNBmhBZfI8jePU64SZDMCrZ2evwOn6mJhu06p4
 rrqQ51NWtlMJZR2HhsOLTSzXvF3aHOTeFAKfrQHl551WLDPRYq08LE/ulXfZOuW9jBWd
 xzgu5sgmMiXoQbY22gjUSYMuZ+MWSX99O6nhAssOFqy56dZQgfiW2UWJSVjxl7H19J4P
 9Sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189184; x=1796793984;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dwn/fqS14pkXVL41kd392CXB87/XC8vMQLdQTh0PoX4=;
 b=EBQJboHAQeJH1BusAZfqYA3kS0LO9rBetkKWAJJSpxZaHMNscg1zd5tmP/GtExoFKw
 dxmmkwhnxImfojebmuAUE6D+NOdXZUmEG3VX5TL5ZIZIbwcbJASuyjt86Z1Tu3NUazG1
 ioAFiLa7sHFyICXCFi1tGEheiAHBGsjdQ8l/FnY6O6q4pCx93SIXfJiqDohOL5XKLik8
 Sq9TvFgr2olpQ3bxvbMkjsXOHbQ6y81phUVWk668Y5oQ+g+TU8JcGRqMIXNRh8SjYJI6
 3HzLel9m+vnaAbKv/VX6VvAStIiP9nfAdTpv6lVWkpRR4XLjGAbecYq2tLPJxoTRlgIr
 I0KA==
X-Gm-Message-State: APuU4Z+F2l6rlme7hk6bQecdTHS+8y53Fl0Sv8fYEDRJCfU56xMD4LnA
 /QU1HF5Ev8Ggz5IoC8cGrhl/j5FsOmUtia3SLaNIa8UhQIJty9jTtsnf
X-Gm-Gg: AZFdTZfyJzbTjlky5HSOip+U0WMK95HhIDceiRQPtmAjFVGDjQ9Tmoy6TN8lI7nVeyA
 cvIMR87xZOasDm1ZQkxm5ZH34tA8zKvlWxpywawFQ+ICuFsPd37U/Tw2z1MHK3x0alc5RoPGbec
 eRgyif4vv+sPGKVUYesQWuZjakP3s4o7mM3iXdVsigIhppI/Rmxhj0gE7EhdJOXcjcSLVg74M83
 fWn9uxuYgeCoWWz+JypYCkl5XVxUvB/jNYlD5Rf+rWdc8UpmaV5a7h5FnjcXCqtV3mTWy6PNxdh
 AclRjbIPzkA0Ej9Oc26AGLWABlMOkvB6Xrh43w9HeUUAIE9VzgGr+UozVfwvwWWg6JwQJhGrwG9
 u3SYlKAqUcIlyau9odwAeR6ncfXBKIFzmEkAJ38pSYPgsuev6WxlqeYDDw/60HLhHj8Po/Hftlb
 yY289xAQgY2qdPxTIUHckUDr/wTV/woSjKjyZs4n8kyUpBSEJVMS/9yGTIFs9WdCHKanf3MSOwT
 0NDqMFvB6PUg5XlV90w11/Cq0sqVm0mkLKxujywIuR4pQd9Il5VxIAuFq1XXZSp3T9Ed2GDc8/R
 H9CXYIqMVSp79rJ1b8x5W5Xsv2SO8nLz+/5Cw/d5w4akGuSw/ioDRbU7rxSNpA==
X-Received: by 2002:a05:6300:270c:10b0:40b:ae8c:6b08 with SMTP id
 adf61e73a8af0-40bae8c7350mr13653665637.50.1796189184462; 
 Tue, 01 Dec 2026 21:26:24 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfa0sm20793128b3a.48.2026.12.01.21.26.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:26:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] hw/ufs: Complete rejected query requests with OCS SUCCESS
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: qemu-devel@nongnu.org, nayeoni.kim@samsung.com
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, farosas@suse.de, lvivier@redhat.com, 
 pbonzini@redhat.com, j-young.choi@samsung.com
In-Reply-To: <20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
References: <CGME20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
 <20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
Date: Wed, 02 Dec 2026 14:26:13 +0900
Message-Id: <179618917346.401302.12108730332370945122.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-pf1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 13:23:10 +0900, Nayeon Kim <nayeoni.kim@samsung.com> wrote:
> When the device rejects a QUERY REQUEST, ufs_exec_query_cmd() puts the
> Query Response code in the QUERY RESPONSE UPIU but also returns
> UFS_REQUEST_FAIL, so the UTRD OCS becomes INVALID COMMAND TABLE
> ATTRIBUTES. A rejected query is a device response, not a host
> controller error. UFSHCI states that the QUERY RESPONSE UPIU completes
> the request.
> 
> [...]

Reviewed-by: Jeuk Kim <jeuk20.kim@samsung.com>

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

