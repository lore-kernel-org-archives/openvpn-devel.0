Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E498B606A337
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h87dxfPZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YtSL6dZC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KXOGTEK1;
	dkim=neutral header.d=openvpn.com header.i=@openvpn.com header.a=rsa-sha256 header.s=google header.b=WyzNXEVD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Reply-To:From:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:
	MIME-Version:Date:Message-ID:Sender:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=RjcbsTKq+QTBFUXJq7YdkA4DFfFbPrFYI5fOBRzdJTI=; b=h87dxfPZ3W3iUJ/YldxPjqE55h
	XuTUQu1y8clz0aFwMXgp/xWwuqpp2Z2TXFGbyIJ+wYzd6pIXLsd5CBRtfDbrLGDRBYci468qsc/c/
	YCRNHH0a7stU2Jxzrvcr/XqINrs2FpgMzpEBc1UrJ7geHDwi9y50C9qgrn3tQ+2elNJw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYkxw-0000000058e-0WiW;
	Wed, 02 Dec 2026 14:05:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <johan@openvpn.com>) id 1xYkxu-0000000058X-1q4Y
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:05:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Subject:From:MIME-Version:Date:Message-ID:
 Content-Type:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IQ+Bx0hLUvjp9FTMLaHaSYietg8wN2ccyCMi8qgps0E=; b=YtSL6dZCIPxrMPFAIIQLhADqiN
 oYzV4DPHyGLwO3wZ2y1/yCFHS70vARFwCj8jQtQKDi5Fh3wEbwn99cfXAyZ4snkXl7GtcTjT5c0XB
 k23eM8OmHJL5sd/dr0z41drEWS8ZUcNWGXKH2zA2kPKTfvFLe4ZiJOUwA8ZP/pTCwc0s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Subject:From:MIME-Version:Date:Message-ID:Content-Type:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IQ+Bx0hLUvjp9FTMLaHaSYietg8wN2ccyCMi8qgps0E=; b=KXOGTEK1m7f41mUbdxQW0vdj3J
 3ioLs0YPZA30phX8L5851sBRvt/C08rvtkqRW8RLjX3qAAgtER7+YE5C4quCATq7XWZ1n/xZngA+z
 r8rkDHG2qVjLq1qQapMTJvMUdlrVYMY2Fv3Lz4bnbDvkKqkArN0zt9/0wwy7ieKDW4+Y=;
Received: from mail-ua1-f44.google.com ([209.85.222.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYkxt-000000002Rp-3pPN for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:05:46 +0000
Received: by mail-ua1-f44.google.com with SMTP id
 a1e0cc1a2514c-99071945aa7so6847910241.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 06:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.com; s=google; t=1796220340; x=1796825140; darn=lists.sourceforge.net;
 h=content-language:to:subject:from:user-agent:mime-version:date
 :message-id:content-type:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IQ+Bx0hLUvjp9FTMLaHaSYietg8wN2ccyCMi8qgps0E=;
 b=WyzNXEVDATjugF3b6O1GPGFDpC055NcBtPvkqJ47z0HX7InIwQ9tuG0J+su8xZGoNy
 8Np1fkfNq6frBQdxRVh67FyZeZso6oEdKW3OSQyiLoUOA9E6xo3NeQ8tpB40eIZMJafx
 7aVkk3YePCL/ZyfdAxpImZb5YntVXaxRZ7dCzewgRJ7YTpxUtRA5UwCx6ypLci0r/jSB
 FlbZm9oYE3qBqCLfK8/6bmSjgzs3SPWuztvRxnuPHyEY004r2Rbv3b4kDhIKkSO3wkQH
 bpo4nuZnJjOid66TPvzouJurY6z+9UjPhPUl5KiUVjkS1QdmH9Xv/KKDwrGyIAoVL6Bv
 FCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796220340; x=1796825140;
 h=content-language:to:subject:from:user-agent:mime-version:date
 :message-id:content-type:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IQ+Bx0hLUvjp9FTMLaHaSYietg8wN2ccyCMi8qgps0E=;
 b=ZEg4LEAPvGbeM4bIlmdvpBKm6g+/jverctwEDyQMQTG4ipe1vXov5T74yeFtvlujnp
 +fXjOZGl0pyFidgRnj/Yj6UqlWO5FFQ6OgbzUalKXP5I8KJQ3JNWLlhPLIklATBp5GWI
 vlMbtPCfKXuEuU+9M90vBQZd3pOakgv0hyqMdCwqdHqmIpL33QT7Qbr9QuXcUW+PaTmk
 CvCiZz0VVG6o8hBJcWKgDLWRwqYQPwLsBlG4tWShB5Iv7nuT9/j+sQKZrbbKgQ0IxWFr
 Iv/O71KuwVyOjQahwoUqEBxK6JsWuZmeVNBE/gjTehxMJwM4s4CcfqSGK0W6ZBJZ+D/M
 dcwA==
X-Gm-Message-State: APuU4Z+fGYRC2eQoZIZEz1wKbRpsPJ8cC7SLlmLzKc4Prqt3AMdXbLtV
 CBlwrd2jdVg6tt6JmOeY5QuQYXXdnTyuh3f1UVhFTxcRfPYDI6KlzlVm2IC7pFF3YDaac75rd+B
 ZzTda6fSK/bXgVOEZj8YJCx6gLt2MHrNF/uNUsIPpjVUOWxDlMHjcP5OaAemzLAgFCPXIOkQEAr
 d05mohfBmu
X-Gm-Gg: AZFdTZeVt4/2xH+i2SMIlCYRDpk1XHgMvVPw/CR/WSXhBaDoyGz7+UhyApGNnC/AWLA
 I++THAS04mtirp+wyXhwqX6itoFMtUG+Bo0qaIud7UrU/FdjwBKS76iBjthzmp+K5oeL5d3GSCg
 X+eeHAfXSvGBbk2/M0ArX3poTmsQvHxFesjJJapzcNFct5kkticrCUf1q8vgj0suj0RSzPqK1ec
 8n28ae8w/pdt+VZ41i8yUwmEVlyomz3BobbiV0S9n7HqgrW4hzAaPRrAKnuIkgBWlyh8ajhRWsQ
 +M3org4uoqXsilVubTk3YP9yXmlcAzhFwGF8dHZimGVLTc3VA7Gb7Xgwv1O4UpoY4j/Tkz7NfLi
 8rwNMk+5vSVBUd7eciRuw9NNlXi0sDTPhYcaZzS3E7RCQah8Xg/fBXYH52WmY8WBcSbWMZBjkAd
 BcKEDACE0WhhdqtsG58qTusHW25jyzAtngvQgOOoh1soaYRQL1dcN21RSGRQ/f+NkDUtA3lKEnU
 kcUUTw3sjJMXAdiM5IoRmw9XZb7qGIRntJpQt0ZhP8uRqSOeeDU6nQRUShIdhgUha/QzorQOcm1
 dTqy7gQTO1LawUY=
X-Received: by 2002:a05:6a00:181d:b0:8a0:23d4:f4e7 with SMTP id
 d2e1a72fcca58-8c87ce33af7mr41012380b3a.38.1796220006377; 
 Wed, 02 Dec 2026 06:00:06 -0800 (PST)
Received: from [172.17.18.103] ([113.252.117.74])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm21068851b3a.23.2026.12.02.06.00.05
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 06:00:05 -0800 (PST)
Message-ID: <3fb8cc5f-3bb8-41ff-8dec-3f5fa0f2c665@openvpn.com>
Date: Wed, 2 Dec 2026 21:00:03 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: openvpn-devel@lists.sourceforge.net
Content-Language: en-US
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYkxt-000000002Rp-3pPN
Subject: [Openvpn-devel]  IRC community meeting summary
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: Johan Draaisma via Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: Johan Draaisma <johan@openvpn.com>
Content-Type: multipart/mixed; boundary="===============6680399294783752089=="
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--===============6680399294783752089==
Content-Type: multipart/alternative;
 boundary="------------Tdi25IGuhRZ080USWIGckKts"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------Tdi25IGuhRZ080USWIGckKts
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Meeting summary for 2 December 2026:

  *

    *Updated: 2.7.x release*
    The next release 2.7.10 is planned for today and will contain some
    further security fixes.
    It will also address a regression with --route-method.

  *

    *Closed: email contacts github*
    A distribution email list was set up for admins of the openvpn
    community github account.
    This was made the new contact address for github activities.

As always you're welcome to join at #openvpn-meeting on Libera IRC 
network every Wednesday at 14:00 Central European Time.

Kind regards,
Johan Draaisma

--------------Tdi25IGuhRZ080USWIGckKts
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p> Meeting summary for 2 December 2026:</p>
    <ul
style="box-sizing: inherit; list-style: circle; padding-left: 1rem; margin-top: 0px; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); color: rgba(0, 0, 0, 0.85); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Helvetica, Arial, sans-serif, &quot;Apple Color Emoji&quot;, &quot;Segoe UI Emoji&quot;, &quot;Segoe UI Symbol&quot;; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; text-align: start; text-indent: 0px; text-transform: none; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
      <li
style="box-sizing: inherit; margin-bottom: 0.2rem; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); margin-left: 1.5rem; list-style-type: disc;">
        <p
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);"><strong
style="box-sizing: inherit; font-weight: bolder; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">Updated:
            2.7.x release</strong><br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          The next release 2.7.10 is planned for today and will contain
          some further security fixes.<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          It will also address a regression with --route-method.</p>
      </li>
      <li
style="box-sizing: inherit; margin-bottom: 0.2rem; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255); margin-left: 1.5rem; list-style-type: disc;">
        <p
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);"><strong
style="box-sizing: inherit; font-weight: bolder; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">Closed:
            email contacts github</strong><br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          A distribution email list was set up for admins of the openvpn
          community github account.<br
style="box-sizing: inherit; scrollbar-width: thin; scrollbar-color: rgba(0, 0, 0, 0.25) rgb(255, 255, 255);">
          This was made the new contact address for github activities.</p>
      </li>
    </ul>
    <p>As always you're welcome to join at #openvpn-meeting on Libera
      IRC network every Wednesday at 14:00 Central European Time. </p>
    <p>Kind regards,<br>
      Johan Draaisma<br>
    </p>
  </body>
</html>

--------------Tdi25IGuhRZ080USWIGckKts--


--===============6680399294783752089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6680399294783752089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6680399294783752089==--

