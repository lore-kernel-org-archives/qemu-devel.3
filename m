Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D724D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 05:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxYXnPN4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcz1I-0001Ad-U9; Mon, 14 Dec 2026 00:54:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergeev0xef@gmail.com>)
 id 1xcz1D-0001AB-8M
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 00:54:39 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sergeev0xef@gmail.com>)
 id 1xcz1B-00068p-QO
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 00:54:38 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so12639115e9.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 21:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797227676; x=1797832476; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OACwwJoo1poDBnEpQtWGraZ2pgB3WE4YclVkiS3A7E0=;
 b=UxYXnPN41+5sKBVGkGbKhDVn46cwJJaWu06XLnTX/jNATdDpGIMcf46Gs1hZvTvAjH
 8ZIg2bmx4Qint5YpWE9R/fgP7COfSyg9Di7WLMdAyyafhsnCPfdgPVrORCQobH1+WBc+
 e9LUUrNUAqRIkRqh3u7kNOht73g7DpXiwdSEJ3oHVNvYfd8rzZYxDPe6Lu4+0ehbL+Uf
 bk/uk1fBxR2wzVgEV/hJnoxI7d0zsHOIMqwjbPRzrTmo9/N6PysrjF14w7bu6vVKUyK2
 wo3rq4fW21MIv0iA2gWGOFtFGEkWpDpErhqV9UQ9DSCNwJL7Y1XjTv2a9GW5Rr+UHOys
 KNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797227676; x=1797832476;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OACwwJoo1poDBnEpQtWGraZ2pgB3WE4YclVkiS3A7E0=;
 b=i6vsAfAHxJhqTmRNcMM4mW5JgPKqHieB51u2WugkgOtAeoQvg3QePd1WwG7WQKcFA/
 +KuodAXNQsGxdzH2I6npNJ08BQXC9rBLZLUalcUZapqezzkpIvtXbmFYc2MBnFBUOsXb
 cRWR2b4s17Ze5J905qUis+g45jg/gHExmpKbe53OBZNbNVUE53D9cPXSHXZnRU6yhOIZ
 2t/ZJjBH579u6f41NcbLbKMrzwTtX+fqyUFZKmzTrPDw+ngCcK1Qqpy+j/A1XZEbfBe6
 7LYy0VGlBvG5WFkYNM5TJXtAIcryBNrLNxphy4K3tCIHyR2bHnqav1pWnXM30QmD+2Al
 X0PA==
X-Forwarded-Encrypted: i=1;
 AL+hErHPP7rB3jPs1TXY0vJhF4D61A3nt78wpjlvark+Yucm2PwkHsTAQsHuw2NE9ZArUiSQLSH8XJlLaY58@nongnu.org
X-Gm-Message-State: APuU4Z9thiv8YRrbhVir9HkVPnUo569cSQ0uzG8kFxD9QshiAXwq82qQ
 ArRSs893IcBKcJpID2MUZNT33KCTix8UmgFgj2b1ZuSzWGZUDX7BWsHP
X-Gm-Gg: AZFdTZfGjPbNu0usqzItNH5XHzb14LqYasetkHAk0tIJDsufjkKLfyPuz9/WknpbFDJ
 BSJxJgQxqDmFzjF7DGDmXZvzPgGOACPWEYOfVjPnfBurgQDJ84NzNvCdVigLCPZ+PYCy/p2p5LV
 ROh74sXv4+WQpGUpnFF9hjXXGwCDroAosoQTM3bb25IplJ10oYmNYn33wPL9RVdPBqFLL3Tg9H1
 0mqU1CbgwcZwPL8koDXiQZpgXbXp/4/5xYUP33DqVbIqyPLMbtP9VoFtM4ipngxfW8JZgrGLPbF
 77r1knhy65G+R+L+kGlwJsH2DuhTa3fN3om6cM2rKPvwC5g7jVZ4LkQr3gi2K5GsccMAVGK6Zqk
 38h4LhLnHWJdFuPU+8tE2iS2lSyr99WlXVwsrKaTVpiFvBnwYZjyr/XsXVvmd+sMIA6j2L72CKd
 9eeDC0NLX1RYeM1Lj/CT4Phu4tjCAiLxdsissUxL78sY+h8XUAqfa+Pp5K2IYkdk1PeTp09rHwV
 Ec39Vg7WCdFCsNkUGRrdGV1yBJmCuU+Qn094IvrbOi3xSzTbfOcefix750863v6StPXhRdW2Q0Q
 rdy5ixDn88uYGEQE9gC1vZOwcV12zYASyaqqRDlV/0ujFrZcj87qU8CV3EjQyiRyQesx598+jBH
 ZBJE/pbVklKhPJfgN
X-Received: by 2002:a05:600c:621b:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bc34d87ccemr90375505e9.25.1797227675633; 
 Sun, 13 Dec 2026 21:54:35 -0800 (PST)
Received: from NB-8855.Dlink ([109.236.105.124])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd83bdd7e7sm37941505e9.7.2026.12.13.21.54.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 21:54:35 -0800 (PST)
From: Aleksandr Sergeev <sergeev0xef@gmail.com>
To: sergeev0xef@gmail.com
Cc: pbonzini@redhat.com, qemu-devel@nongnu.org, richard.henderson@linaro.org
Subject: Re: [PATCH] accel/tcg/cpu-exec.c: Wake up gdb client after WFI
Date: Mon, 14 Dec 2026 08:54:29 +0300
Message-ID: <20261214055429.437007-1-sergeev0xef@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207100641.88850-1-sergeev0xef@gmail.com>
References: <20261207100641.88850-1-sergeev0xef@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=sergeev0xef@gmail.com; helo=mail-wm1-x331.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://lore.kernel.org/qemu-devel/20261207100641.88850-1-sergeev0xef@gmail.com/

Please take a look

